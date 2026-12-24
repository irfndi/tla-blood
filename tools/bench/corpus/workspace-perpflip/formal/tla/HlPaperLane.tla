---------------------------- MODULE HlPaperLane ------------------------------
EXTENDS Naturals, TLC
\* HL paper lane (Phase 0) under CONCURRENT ticks.
\*
\* Code under model (sync commit cf862ba):
\*   apps/worker/src/hyperliquid/paper.ts
\*     runHyperliquidPaper    - one cron tick: read open rows, sweep each,
\*                              then sweep entries (openRows = tick-start read)
\*     sweepOpenPosition      - funding accrual + decideFlip + updateHlPosition
\*     tryOpenCandidate       - selectLatestHlPosition, fetch candles,
\*                              insertHlPosition (unconditional INSERT)
\*     sweepHlEntries         - daily-cap + slot checks on stale reads, loop
\*     insertHlPosition       - raw INSERT, no uniqueness guard
\*     updateHlPosition       - raw UPDATE ... WHERE id = ? (no status/version
\*                              guard: last writer wins, stale or not)
\*   apps/worker/src/scheduled.ts - 1-min cron; Cloudflare cron invocations
\*     can overlap and there is no lock, so two ticks interleave freely.
\*
\* Model abstraction (bounded, deliberately small):
\*   - 2 coins {c1, c2}; row r1 is a pre-existing OPEN c1 position
\*     (sold 0, funding 0, lastChecked 0). c2 is the entry candidate both
\*     ticks try to open. Rows r2/r3 are the (at most two) inserted rows.
\*   - 2 ticks {t1, t2} with now t1 = 1, t2 = 2 (time units). Each tick:
\*     sweepRead -> sweepCompute -> sweepUpdate -> entryRead ->
\*     entryLatest -> entryGap -> entryInsert -> done.
\*     sweepRead/entryRead/entryLatest are the SELECTs; entryGap is the
\*     awaited candle fetch between the latest-read and the INSERT in
\*     tryOpenCandidate; sweepCompute is the pure decideFlip evaluation.
\*   - decideFlip is abstracted to its soldPct effect: hold (0), tp
\*     (sell up to cumulative 50), stop (sell all remaining). Price paths
\*     that produce each are left to the checker (nondeterministic choice),
\*     which is exactly the concurrency question: can the two ticks'
\*     decisions, computed from stale reads, be written in a bad order?
\*   - Funding delta = max(0, now - viewLastChecked) in units of one
\*     time unit at full remaining notional (fundingPnlUsd is linear in
\*     heldMs; the soldPct scaling does not change any invariant here).
\*   - notional per entry is VARIABLE (Slice B): entrySize[t] is chosen
\*     nondeterministically at EntryGap from {0, 1, 2, 4} QUARTER-units
\*     (= 0, 1/4, 1/2, 1 x unit; 0 = stability/confidence skip, no insert).
\*     DailyCap = 1 unit = 4 quarter-units; dailyOpened sums entrySize.
\*     MaxOpen = 2 rows.
\*     openCount counts ROWS (code counts distinct open coins for slots;
\*     counting rows is stricter after a duplicate, never weaker for the
\*     slot invariant before any duplicate exists).
\*   - cheapGate/evaluateHlSignal pass for c2 and cooldown has elapsed:
\*     the entry is always attempted when the reads allow it.
\*
\* Constant Atomic selects the variant:
\*   FALSE = production code as written (read-then-write, unconditional
\*           INSERT and UPDATE).
\*   TRUE  = fixed variant: entry INSERT rechecks the DB atomically
\*           (no open row for the coin, daily cap, slot free) and the
\*           position UPDATE is a compare-and-swap on (status='open',
\*           sold_pct, last_checked_at) as read; a stale tick aborts its
\*           sweep and retries on the next cron minute.
\*
\* Invariants (the promises):
\*   AtMostOneOpenPerCoin  - at most one open position per coin
\*   OpenSlotsNotExceeded  - open rows never exceed hlMaxOpenPositions
\*   DailyCapNotExceeded   - daily opened notional never exceeds the cap
\*   SoldPctMonotonic      - sold_pct never decreases (no lost update,
\*                           no reopen of a closed row)
\*   ClosedStaysClosed     - once sold reaches 100 the row stays closed
\*   FundingMonotonic      - cumulative funding never rewound by a stale
\*                           writer (a rewind + lastChecked rewind makes
\*                           the NEXT tick re-accrue the same interval)
\*   LastCheckedMonotonic  - last_checked_at never moves backwards

CONSTANT Atomic
CONSTANTS Coins, Ticks, Rows, MaxOpen, DailyCap

ExistingRow == "r1"
CandidateCoin == "c2"

nowVal(t) == IF t = "t1" THEN 1 ELSE 2

VARIABLES rowCoin, rowStatus, rowSold, rowFunding, rowLast,
          highSold, highFunding, highLast,
          openCount, dailyOpened,
          pc, viewSold, viewFunding, viewLast,
          sellKind, sellPct, entrySize,
          seenDaily, seenOpenCount, seenLatestOpen

vars == <<rowCoin, rowStatus, rowSold, rowFunding, rowLast,
          highSold, highFunding, highLast,
          openCount, dailyOpened,
          pc, viewSold, viewFunding, viewLast,
          sellKind, sellPct, entrySize,
          seenDaily, seenOpenCount, seenLatestOpen>>

IsOpenCoin(c) == \E r \in Rows : rowCoin[r] = c /\ rowStatus[r] = "open"

Init ==
  /\ rowCoin   = [r \in Rows |-> IF r = ExistingRow THEN "c1" ELSE "none"]
  /\ rowStatus = [r \in Rows |-> IF r = ExistingRow THEN "open" ELSE "empty"]
  /\ rowSold = [r \in Rows |-> 0]
  /\ rowFunding = [r \in Rows |-> 0]
  /\ rowLast = [r \in Rows |-> 0]
  /\ highSold = [r \in Rows |-> 0]
  /\ highFunding = [r \in Rows |-> 0]
  /\ highLast = [r \in Rows |-> 0]
  /\ openCount = 1
  /\ dailyOpened = 0
  /\ pc = [t \in Ticks |-> "sweepRead"]
  /\ viewSold = [t \in Ticks |-> 0]
  /\ viewFunding = [t \in Ticks |-> 0]
  /\ viewLast = [t \in Ticks |-> 0]
  /\ sellKind = [t \in Ticks |-> "hold"]
  /\ sellPct = [t \in Ticks |-> 0]
  /\ entrySize = [t \in Ticks |-> 4]
  /\ seenDaily = [t \in Ticks |-> 0]
  /\ seenOpenCount = [t \in Ticks |-> 0]
  /\ seenLatestOpen = [t \in Ticks |-> FALSE]

\* --- sweepOpenPosition: selectOpenHlPositions read (tick-start snapshot) ---
SweepRead(t) ==
  /\ pc[t] = "sweepRead"
  /\ pc' = [pc EXCEPT ![t] = "sweepCompute"]
  /\ viewSold' = [viewSold EXCEPT ![t] = rowSold[ExistingRow]]
  /\ viewFunding' = [viewFunding EXCEPT ![t] = rowFunding[ExistingRow]]
  /\ viewLast' = [viewLast EXCEPT ![t] = rowLast[ExistingRow]]
  /\ UNCHANGED <<entrySize, rowCoin, rowStatus, rowSold, rowFunding, rowLast,
                 highSold, highFunding, highLast, openCount, dailyOpened,
                 sellKind, sellPct, seenDaily, seenOpenCount, seenLatestOpen>>

\* --- sweepOpenPosition: decideFlip on the (possibly stale) read row ---
SweepCompute(t) ==
  /\ pc[t] = "sweepCompute"
  /\ \E k \in {"hold", "tp", "stop"} :
       /\ (k # "tp" \/ viewSold[t] + 1 <= 50)
       /\ (k # "stop" \/ viewSold[t] + 1 <= 100)
       /\ sellKind' = [sellKind EXCEPT ![t] = k]
       /\ sellPct' = [sellPct EXCEPT ![t] =
            IF k = "hold" THEN 0
            ELSE IF k = "tp" THEN 50 - viewSold[t]
            ELSE 100 - viewSold[t]]
       /\ pc' = [pc EXCEPT ![t] = "sweepUpdate"]
  /\ UNCHANGED <<entrySize, rowCoin, rowStatus, rowSold, rowFunding, rowLast,
                 highSold, highFunding, highLast, openCount, dailyOpened,
                 viewSold, viewFunding, viewLast,
                 seenDaily, seenOpenCount, seenLatestOpen>>

\* --- sweepOpenPosition: updateHlPosition write ---
\* Buggy: UPDATE ... WHERE id = ? with values computed from the stale read.
\* Fixed (Atomic): CAS on status='open' AND sold_pct AND last_checked_at
\* as read, plus the tick's now no older than the stored last_checked_at
\* (a slow tick must not rewind it); on mismatch the sweep aborts and
\* the next cron minute retries with a fresh read.
SweepUpdate(t) ==
  LET soldNew == IF viewSold[t] + sellPct[t] > 100 THEN 100
                 ELSE viewSold[t] + sellPct[t]
      fundDelta == LET d == nowVal(t) - viewLast[t] IN IF d > 0 THEN d ELSE 0
      fundNew == viewFunding[t] + fundDelta
      casOK == rowStatus[ExistingRow] = "open"
               /\ rowSold[ExistingRow] = viewSold[t]
               /\ rowLast[ExistingRow] = viewLast[t]
               /\ viewLast[t] <= nowVal(t)
  IN /\ pc[t] = "sweepUpdate"
     /\ IF Atomic /\ ~casOK
        THEN /\ pc' = [pc EXCEPT ![t] = "entryRead"]
             /\ UNCHANGED <<entrySize, rowCoin, rowStatus, rowSold, rowFunding, rowLast,
                            highSold, highFunding, highLast, openCount,
                            dailyOpened, viewSold, viewFunding, viewLast,
                            sellKind, sellPct, seenDaily, seenOpenCount,
                            seenLatestOpen>>
        ELSE /\ rowSold' = [rowSold EXCEPT ![ExistingRow] = soldNew]
             /\ rowFunding' = [rowFunding EXCEPT ![ExistingRow] = fundNew]
             /\ rowLast' = [rowLast EXCEPT ![ExistingRow] = nowVal(t)]
             /\ rowStatus' = [rowStatus EXCEPT ![ExistingRow] =
                  IF soldNew >= 100 THEN "closed" ELSE "open"]
             /\ highSold' = [highSold EXCEPT ![ExistingRow] =
                  IF soldNew > highSold[ExistingRow] THEN soldNew
                  ELSE highSold[ExistingRow]]
             /\ highFunding' = [highFunding EXCEPT ![ExistingRow] =
                  IF fundNew > highFunding[ExistingRow] THEN fundNew
                  ELSE highFunding[ExistingRow]]
             /\ highLast' = [highLast EXCEPT ![ExistingRow] =
                  IF nowVal(t) > highLast[ExistingRow] THEN nowVal(t)
                  ELSE highLast[ExistingRow]]
             /\ openCount' =
                  (LET wasOpen == rowStatus[ExistingRow] = "open"
                       isOpen == soldNew + 1 <= 100
                   IN IF wasOpen /\ ~isOpen THEN openCount - 1
                      ELSE IF ~wasOpen /\ isOpen THEN openCount + 1
                      ELSE openCount)
             /\ pc' = [pc EXCEPT ![t] = "entryRead"]
             /\ UNCHANGED <<entrySize, rowCoin, dailyOpened, viewSold, viewFunding,
                            viewLast, sellKind, sellPct, seenDaily,
                            seenOpenCount, seenLatestOpen>>

\* --- sweepHlEntries: daily-cap + slot reads ---
\* Code reads sumHlNotionalOpenedSince and derives slots from the
\* tick-start openRows; both checks happen here, before any insert.
EntryRead(t) ==
  /\ pc[t] = "entryRead"
  /\ seenDaily' = [seenDaily EXCEPT ![t] = dailyOpened]
  /\ seenOpenCount' = [seenOpenCount EXCEPT ![t] = openCount]
  /\ pc' = [pc EXCEPT ![t] =
       IF dailyOpened + 4 <= DailyCap * 4 /\ openCount + 1 <= MaxOpen
       THEN "entryLatest" ELSE "done"]
  /\ UNCHANGED <<entrySize, rowCoin, rowStatus, rowSold, rowFunding, rowLast,
                 highSold, highFunding, highLast, openCount, dailyOpened,
                 viewSold, viewFunding, viewLast, sellKind, sellPct,
                 seenLatestOpen>>

\* --- tryOpenCandidate: selectLatestHlPosition freshness read ---
EntryLatest(t) ==
  /\ pc[t] = "entryLatest"
  /\ seenLatestOpen' = [seenLatestOpen EXCEPT ![t] = IsOpenCoin(CandidateCoin)]
  /\ pc' = [pc EXCEPT ![t] =
       IF IsOpenCoin(CandidateCoin) THEN "done" ELSE "entryGap"]
  /\ UNCHANGED <<entrySize, rowCoin, rowStatus, rowSold, rowFunding, rowLast,
                 highSold, highFunding, highLast, openCount, dailyOpened,
                 viewSold, viewFunding, viewLast, sellKind, sellPct,
                 seenDaily, seenOpenCount>>

\* --- tryOpenCandidate: awaited candle fetch + signal evaluation ---
\* The gap during which the other tick runs to completion.
EntryGap(t) ==
  /\ pc[t] = "entryGap"
  /\ \E sz \in {0, 1, 2, 4} :
       /\ entrySize' = [entrySize EXCEPT ![t] = sz]
       /\ pc' = [pc EXCEPT ![t] = "entryInsert"]
  /\ UNCHANGED <<rowCoin, rowStatus, rowSold, rowFunding, rowLast,
                 highSold, highFunding, highLast, openCount, dailyOpened,
                 viewSold, viewFunding, viewLast, sellKind, sellPct,
                 seenDaily, seenOpenCount, seenLatestOpen>>

\* --- tryOpenCandidate: insertHlPosition ---
\* Buggy: unconditional INSERT (the seen* guards are stale by now).
\* Fixed (Atomic): the INSERT rechecks the live DB in the same step
\* (no open row for the coin, daily cap over SUM(entrySize), slot free),
\* as a partial unique index on open rows / conditional insert would
\* enforce in D1. entrySize = 0 (Slice B stability/confidence skip) takes
\* the Reject branch in both variants: no insert, tick done.
EntryInsertAtomicOk(t) ==
  LET freeRows == {r \in Rows : rowStatus[r] = "empty"}
  IN /\ pc[t] = "entryInsert"
     /\ Atomic
     /\ freeRows # {}
     /\ entrySize[t] > 0
     /\ ~IsOpenCoin(CandidateCoin)
     /\ dailyOpened + entrySize[t] <= DailyCap * 4
     /\ openCount + 1 <= MaxOpen
     /\ \E r \in freeRows :
          /\ rowCoin' = [rowCoin EXCEPT ![r] = CandidateCoin]
          /\ rowStatus' = [rowStatus EXCEPT ![r] = "open"]
          /\ rowSold' = [rowSold EXCEPT ![r] = 0]
          /\ rowFunding' = [rowFunding EXCEPT ![r] = 0]
          /\ rowLast' = [rowLast EXCEPT ![r] = nowVal(t)]
          /\ highSold' = [highSold EXCEPT ![r] = 0]
          /\ highFunding' = [highFunding EXCEPT ![r] = 0]
          /\ highLast' = [highLast EXCEPT ![r] = nowVal(t)]
          /\ openCount' = openCount + 1
          /\ dailyOpened' = dailyOpened + entrySize[t]
          /\ pc' = [pc EXCEPT ![t] = "done"]
          /\ UNCHANGED <<entrySize, viewSold, viewFunding, viewLast,
                         sellKind, sellPct, seenDaily,
                         seenOpenCount, seenLatestOpen>>

EntryInsertAtomicReject(t) ==
  LET freeRows == {r \in Rows : rowStatus[r] = "empty"}
  IN /\ pc[t] = "entryInsert"
     /\ Atomic
     /\ ~(entrySize[t] > 0 /\ freeRows # {} /\ ~IsOpenCoin(CandidateCoin)
           /\ dailyOpened + entrySize[t] <= DailyCap * 4 /\ openCount + 1 <= MaxOpen)
     /\ pc' = [pc EXCEPT ![t] = "done"]
     /\ UNCHANGED <<entrySize, rowCoin, rowStatus, rowSold, rowFunding, rowLast,
                    highSold, highFunding, highLast, openCount, dailyOpened,
                    viewSold, viewFunding, viewLast, sellKind, sellPct,
                    seenDaily, seenOpenCount, seenLatestOpen>>

EntryInsertBuggy(t) ==
  LET freeRows == {r \in Rows : rowStatus[r] = "empty"}
  IN /\ pc[t] = "entryInsert"
     /\ ~Atomic
     /\ entrySize[t] > 0
     /\ freeRows # {}
     /\ \E r \in freeRows :
          /\ rowCoin' = [rowCoin EXCEPT ![r] = CandidateCoin]
          /\ rowStatus' = [rowStatus EXCEPT ![r] = "open"]
          /\ rowSold' = [rowSold EXCEPT ![r] = 0]
          /\ rowFunding' = [rowFunding EXCEPT ![r] = 0]
          /\ rowLast' = [rowLast EXCEPT ![r] = nowVal(t)]
          /\ highSold' = [highSold EXCEPT ![r] = 0]
          /\ highFunding' = [highFunding EXCEPT ![r] = 0]
          /\ highLast' = [highLast EXCEPT ![r] = nowVal(t)]
          /\ openCount' = openCount + 1
          /\ dailyOpened' = dailyOpened + entrySize[t]
          /\ pc' = [pc EXCEPT ![t] = "done"]
          /\ UNCHANGED <<entrySize, viewSold, viewFunding, viewLast,
                         sellKind, sellPct, seenDaily,
                         seenOpenCount, seenLatestOpen>>

EntryInsert(t) ==
  EntryInsertAtomicOk(t) \/ EntryInsertAtomicReject(t) \/ EntryInsertBuggy(t)

Finished == (\A t \in Ticks : pc[t] = "done") /\ UNCHANGED vars

Next ==
  \/ \E t \in Ticks : SweepRead(t)
  \/ \E t \in Ticks : SweepCompute(t)
  \/ \E t \in Ticks : SweepUpdate(t)
  \/ \E t \in Ticks : EntryRead(t)
  \/ \E t \in Ticks : EntryLatest(t)
  \/ \E t \in Ticks : EntryGap(t)
  \/ \E t \in Ticks : EntryInsert(t)
  \/ Finished

Spec == Init /\ [][Next]_vars

\* ----------------------------- invariants -----------------------------
TypeOK ==
  /\ \A r \in Rows : rowCoin[r] \in {"c1", "c2", "none"}
  /\ \A r \in Rows : rowStatus[r] \in {"open", "closed", "empty"}
  /\ \A r \in Rows : rowSold[r] \in {0, 50, 100}
  /\ \A r \in Rows : rowFunding[r] \in 0..6
  /\ \A r \in Rows : rowLast[r] \in 0..2
  /\ \A r \in Rows : highSold[r] \in {0, 50, 100}
  /\ \A r \in Rows : highFunding[r] \in 0..6
  /\ \A r \in Rows : highLast[r] \in 0..2
  /\ openCount \in 0..3
  /\ dailyOpened \in 0..8
  /\ \A t \in Ticks : entrySize[t] \in {0, 1, 2, 4}
  /\ \A t \in Ticks : pc[t] \in {"sweepRead", "sweepCompute", "sweepUpdate",
                                "entryRead", "entryLatest", "entryGap",
                                "entryInsert", "done"}
  /\ \A t \in Ticks : sellKind[t] \in {"hold", "tp", "stop"}
  /\ \A t \in Ticks : sellPct[t] \in {0, 50, 100}

AtMostOneOpenPerCoin ==
  \A c \in Coins : \A a, b \in Rows :
    (a # b /\ rowCoin[a] = c /\ rowCoin[b] = c
     /\ rowStatus[a] = "open" /\ rowStatus[b] = "open") => FALSE

OpenSlotsNotExceeded == openCount <= MaxOpen

DailyCapNotExceeded == dailyOpened <= DailyCap * 4

SoldPctMonotonic == \A r \in Rows : rowSold[r] >= highSold[r]

ClosedStaysClosed ==
  \A r \in Rows : highSold[r] = 100 => rowStatus[r] = "closed"

FundingMonotonic == \A r \in Rows : rowFunding[r] >= highFunding[r]

LastCheckedMonotonic == \A r \in Rows : rowLast[r] >= highLast[r]

=============================================================================

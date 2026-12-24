---------------------------- MODULE RotationRebalance ------------------------------
EXTENDS Naturals, TLC
\* Daily rotation rebalance under overlapping ticks (sync commit c491e88):
\* one idempotent rebalance per UTC day via an atomic day claim, and a
\* kill switch that flattens the rotation book only.
\*
\* Code under model:
\*   apps/worker/src/hyperliquid/rotation-paper.ts
\*     runRotationPaper      - one tick: paper-only refusal; open-book read;
\*                             kill-switch branch when [rotation] disabled;
\*                             funding accrual; state read (early exit when
\*                             last_rebalance_day = today); universe +
\*                             lookback fetch; rankUniverse/selectPositions/
\*                             rebalanceDecision; day claim; apply orders
\*     claimRebalanceDay     - INSERT OR IGNORE the state row, then
\*                             UPDATE ... SET last_rebalance_day = day
\*                             WHERE id = 1 AND (last_rebalance_day IS NULL
\*                             OR last_rebalance_day <> day) RETURNING id:
\*                             exactly one overlapping tick claims the day
\*     flattenRotationBook   - kill switch: closes every open rotation leg
\*                             in hl_rotation_positions (funding accrued to
\*                             the exit mark); never touches the minute
\*                             lane's hl_paper_positions book
\*     applyRotationOrders   - opens/closes/adjusts legs paper-only at
\*                             taker rates; no exchange submission exists
\*   packages/core/src/hyperliquid/rotation.ts
\*     rankUniverse / selectPositions / rebalanceDecision - pure ranking,
\*                             equal-weight sleeves capped at
\*                             grossExposure <= 1, drift-band order diff
\*   apps/rivet/src/live.ts  - the Rivet actor runs the same
\*                             runRotationPaper tick, and its Tick handler
\*                             runs it even when [hl] is off (the rotation
\*                             profile), so cron/actor ticks can overlap.
\*
\* Model abstraction (bounded, deliberately small):
\*   - 3 ticks: t1, t2 on UTC day d1 (the overlapping pair) and t3 on d2.
\*     t3's first step is gated on t1/t2 being done: a next-day tick
\*     cannot start before the previous day's ticks in real time.
\*   - Each tick: read -> compute -> claim -> apply -> done, or
\*     read -> flatten -> done when rotation is disabled. read includes
\*     the state early-exit read (an optimization only — the claim CAS
\*     rechecks the live state row, as in code). compute folds the
\*     snapshot/lookback fetch + ranking + order diff into one step:
\*     the orders are deterministic in the inputs, so the concurrency
\*     question is solely who may apply them, and how often.
\*   - enabled is the loaded-profile [rotation] flag: fixed for a run
\*     (profiles load once per process/tick; a disable lands as a fresh
\*     tick view — the flatten branch is exercised exhaustively by the
\*     enabled=FALSE initial states instead of a mid-run toggle).
\*   - rotOpen counts open rotation legs (starts at 2); minuteOpen is a
\*     presence flag for the minute paper book (starts at 1), included
\*     so "flattens rotation ONLY" is checkable. Per-leg funding accrual
\*     CAS writes (updateRotationCas) share the CAS shape already modeled
\*     in HlPaperLane and are abstracted away here.
\*   - An apply event stands for one tick applying its full computed
\*     order list (opens/closes/adjusts) to the paper book.
\*
\* Constant Atomic selects the variant:
\*   TRUE  = production shape: the claim is the single-step CAS above
\*           (live recheck of last_rebalance_day <> day); a losing tick
\*           discards its orders; only a claiming tick applies; the
\*           disabled branch flattens rotation legs and nothing else.
\*   FALSE = unchecked shape: the claim writes the day unconditionally
\*           from the tick's stale read and reports no claim, yet the
\*           tick applies its orders anyway; the flatten branch also
\*           closes the minute-lane book (wrong table).
\*
\* Invariants (the promises):
\*   AtMostOneRebalancePerDay   - each UTC day is applied at most once
\*   RebalanceOnlyAfterClaim    - only the tick that claimed the day may
\*           apply orders for it (no stale-read applies)
\*   KillSwitchFlattensRotationOnly - a disabled run ends with the
\*           rotation book flat and the minute book untouched
\*   NoRebalanceWhenDisabled    - no apply event while disabled
\*   LastRebalanceDayMonotonic  - last_rebalance_day never moves backward

CONSTANT Atomic
CONSTANTS Ticks

dayOf(t) == IF t = "t3" THEN "d2" ELSE "d1"
dayNum(d) == IF d = "d2" THEN 2 ELSE IF d = "d1" THEN 1 ELSE 0

VARIABLES pc, stateDay, highDay, rotOpen, minuteOpen, enabled,
          claimOk, applied, noClaimApply, applyCountD1, applyCountD2

vars == <<pc, stateDay, highDay, rotOpen, minuteOpen, enabled,
          claimOk, applied, noClaimApply, applyCountD1, applyCountD2>>

AllDone == \A t \in Ticks : pc[t] = "done"
PrevDayDone == pc["t1"] = "done" /\ pc["t2"] = "done"

Init ==
  /\ enabled \in BOOLEAN
  /\ stateDay = "none"
  /\ highDay = 0
  /\ rotOpen = 2
  /\ minuteOpen = 1
  /\ pc = [t \in Ticks |-> "read"]
  /\ claimOk = [t \in Ticks |-> FALSE]
  /\ applied = [t \in Ticks |-> FALSE]
  /\ noClaimApply = [t \in Ticks |-> FALSE]
  /\ applyCountD1 = 0
  /\ applyCountD2 = 0

\* --- tick start: open-book + state reads, paper-only and kill branches ---
ReadState(t) ==
  /\ pc[t] = "read"
  /\ (t # "t3" \/ PrevDayDone)
  /\ pc' = [pc EXCEPT ![t] = IF enabled THEN "compute" ELSE "flatten"]
  /\ UNCHANGED <<stateDay, highDay, rotOpen, minuteOpen, enabled,
                 claimOk, applied, noClaimApply, applyCountD1, applyCountD2>>

\* --- snapshot/lookback fetch + rank/select/diff (deterministic inputs) ---
Compute(t) ==
  /\ pc[t] = "compute"
  /\ pc' = [pc EXCEPT ![t] = "claim"]
  /\ UNCHANGED <<stateDay, highDay, rotOpen, minuteOpen, enabled,
                 claimOk, applied, noClaimApply, applyCountD1, applyCountD2>>

\* --- claimRebalanceDay: the atomic day CAS (production) ---
ClaimFixed(t) ==
  /\ pc[t] = "claim"
  /\ Atomic
  /\ IF stateDay # dayOf(t)
     THEN /\ stateDay' = dayOf(t)
          /\ highDay' = IF dayNum(dayOf(t)) > highDay
                        THEN dayNum(dayOf(t)) ELSE highDay
          /\ claimOk' = [claimOk EXCEPT ![t] = TRUE]
          /\ pc' = [pc EXCEPT ![t] = "apply"]
     ELSE /\ claimOk' = [claimOk EXCEPT ![t] = FALSE]
          /\ pc' = [pc EXCEPT ![t] = "done"]
          /\ UNCHANGED <<stateDay, highDay>>
  /\ UNCHANGED <<rotOpen, minuteOpen, enabled, applied, noClaimApply,
                 applyCountD1, applyCountD2>>

\* --- unchecked shape: stale unconditional write, no claim reported ---
ClaimBuggy(t) ==
  /\ pc[t] = "claim"
  /\ ~Atomic
  /\ stateDay' = dayOf(t)
  /\ highDay' = IF dayNum(dayOf(t)) > highDay
                THEN dayNum(dayOf(t)) ELSE highDay
  /\ claimOk' = [claimOk EXCEPT ![t] = FALSE]
  /\ pc' = [pc EXCEPT ![t] = "apply"]
  /\ UNCHANGED <<rotOpen, minuteOpen, enabled, applied, noClaimApply,
                 applyCountD1, applyCountD2>>

\* --- applyRotationOrders: only the claiming tick applies (production) ---
Apply(t) ==
  /\ pc[t] = "apply"
  /\ (~Atomic \/ claimOk[t])
  /\ applied' = [applied EXCEPT ![t] = TRUE]
  /\ noClaimApply' = [noClaimApply EXCEPT ![t] = ~claimOk[t]]
  /\ applyCountD1' = IF dayOf(t) = "d1" THEN applyCountD1 + 1 ELSE applyCountD1
  /\ applyCountD2' = IF dayOf(t) = "d2" THEN applyCountD2 + 1 ELSE applyCountD2
  /\ pc' = [pc EXCEPT ![t] = "done"]
  /\ UNCHANGED <<stateDay, highDay, rotOpen, minuteOpen, enabled, claimOk>>

\* --- kill switch: flattenRotationBook closes rotation legs only ---
FlattenFixed(t) ==
  /\ pc[t] = "flatten"
  /\ Atomic
  /\ rotOpen' = 0
  /\ pc' = [pc EXCEPT ![t] = "done"]
  /\ UNCHANGED <<stateDay, highDay, minuteOpen, enabled, claimOk, applied,
                 noClaimApply, applyCountD1, applyCountD2>>

FlattenBuggy(t) ==
  /\ pc[t] = "flatten"
  /\ ~Atomic
  /\ rotOpen' = 0
  /\ minuteOpen' = 0
  /\ pc' = [pc EXCEPT ![t] = "done"]
  /\ UNCHANGED <<stateDay, highDay, enabled, claimOk, applied,
                 noClaimApply, applyCountD1, applyCountD2>>

Finished == AllDone /\ UNCHANGED vars

Next ==
  \/ \E t \in Ticks : ReadState(t)
  \/ \E t \in Ticks : Compute(t)
  \/ \E t \in Ticks : ClaimFixed(t)
  \/ \E t \in Ticks : ClaimBuggy(t)
  \/ \E t \in Ticks : Apply(t)
  \/ \E t \in Ticks : FlattenFixed(t)
  \/ \E t \in Ticks : FlattenBuggy(t)
  \/ Finished

Spec == Init /\ [][Next]_vars

\* ----------------------------- invariants -----------------------------
TypeOK ==
  /\ enabled \in BOOLEAN
  /\ stateDay \in {"none", "d1", "d2"}
  /\ highDay \in 0..2
  /\ rotOpen \in 0..2
  /\ minuteOpen \in 0..1
  /\ \A t \in Ticks : pc[t] \in {"read", "compute", "claim", "apply",
                                 "flatten", "done"}
  /\ \A t \in Ticks : claimOk[t] \in BOOLEAN
  /\ \A t \in Ticks : applied[t] \in BOOLEAN
  /\ \A t \in Ticks : noClaimApply[t] \in BOOLEAN
  /\ applyCountD1 \in 0..2
  /\ applyCountD2 \in 0..1

AtMostOneRebalancePerDay == applyCountD1 <= 1 /\ applyCountD2 <= 1

RebalanceOnlyAfterClaim == \A t \in Ticks : ~noClaimApply[t]

KillSwitchFlattensRotationOnly ==
  (AllDone /\ ~enabled) => (rotOpen = 0 /\ minuteOpen = 1)

NoRebalanceWhenDisabled == \A t \in Ticks : applied[t] => enabled

LastRebalanceDayMonotonic == dayNum(stateDay) >= highDay

=============================================================================

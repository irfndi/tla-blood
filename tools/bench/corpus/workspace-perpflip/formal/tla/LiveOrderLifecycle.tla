---------------------------- MODULE LiveOrderLifecycle ------------------------------
EXTENDS Naturals, TLC
\* NOTE (Slice B): confidence sizing only SHRINKS intent notionals below the
\* profile cap (fraction <= 1 of maxEnterUsd, itself <= the live cap by
\* profile cross-check), and below-$10 sized entries skip at paper entry —
\* the guard/cap invariants below are unchanged by variable sizing.
\*
\* Armed live submit lifecycle under a disarm race (sync commit c491e88):
\* intent -> env/guard check -> ledger insert -> submit (entry +
\* reduce-only SL/TP triggers) -> venue outcome -> reconcile, with two
\* overlapping ticks, deterministic cloids, and an operator kill switch.
\*
\* Code under model:
\*   packages/core/src/hyperliquid/live/order-intent.ts
\*     buildOrderIntent     - validated intent: allowlisted coin, leverage
\*                            <= min(profile, coin, hard 3), notional caps,
\*                            isolated; entry + stop-first reduce-only
\*                            triggers with deterministic cloids, stop on
\*                            the correct side of entry (long: stop below,
\*                            TPs above; mirrored for short)
\*   packages/core/src/hyperliquid/live/guard.ts
\*     evaluateLiveGuard    - live mode needs live-enabled + dry_run off +
\*                            armed_for_live on + paper off, on top of the
\*                            coin/leverage/notional rails (both modes)
\*   packages/core/src/config/profile.ts
\*     liveRealMoneyArmed   - the 4-way interlock predicate
\*   packages/core/src/hyperliquid/live/signer.ts
\*     readAgentWalletEnv   - env agent-wallet pair validation (env only)
\*     buildExchangeAction  - IOC entry + reduce-only positionTpsl triggers
\*   packages/core/src/hyperliquid/live/exchange.ts
\*     submitLiveIntent     - updateLeverage (isolated, clamped) then the
\*                            positionTpsl order batch; per-order statuses
\*     makeLiveTransportFromEnv - missing/invalid env refuses transport
\*   apps/worker/src/hyperliquid/paper.ts
\*     resolveTickLiveGate  - armed but env keys missing refuses the tick;
\*                            not armed runs kill-switch maintenance first
\*     submitOneLiveRow     - intent -> open-status skip -> guard+caps+
\*                            duplicate-position refusal -> ledger insert
\*                            (entry-cloid PK, INSERT OR IGNORE) BEFORE submit
\*     executeLiveSubmit    - submit + per-cloid status write-back; entry
\*                            reject logs and marks the group rejected
\*     fetchAndReconcileLiveState / runLiveReconcilePass
\*                          - venue snapshot diffed into the ledger before
\*                            new submits; failed fetch refuses new submits
\*     runLiveKillSwitchPass - disarmed: cancels still-resting UNFILLED
\*                            entry groups (entry + triggers) by cloid;
\*                            filled positions keep exchange-side TP/SL
\*   The Rivet actor (apps/rivet/src/live.ts) runs the same tick code path
\*   with its own loaded profile, so two processes can hold different
\*   armed views of the same intent at once.
\*
\* Model abstraction (bounded, deliberately small):
\*   - 2 ticks {t1, t2} chase the SAME intent (same cloid: deriveCloid is
\*     deterministic in the cloid seed — paper row epoch:id — so retries
\*     and overlapping ticks converge on one cloid by construction).
\*   - Each tick: build -> guard -> ledger -> submit -> reconcile -> done.
\*     build chooses an intent-quality class; guard is evaluateLiveGuard
\*     on the tick's flag snapshot; ledger is the INSERT OR IGNORE entry
\*     PK step; submit hands the positionTpsl batch to the venue, which
\*     nondeterministically answers filled/resting/partial/rejected;
\*     reconcile is the per-tick venue-state diff/write-back.
\*   - isArmed / hasKeys are the operator/env state the guard reads.
\*     Init leaves both free (the checker tries every combination);
\*     a Disarm step models the operator flipping the deployed profile
\*     to disarmed (kill switch) while ticks are in flight — in code
\*     that lands as a fresh tick/process view, never a mid-tick config
\*     mutation (profiles are loaded once per tick).
\*   - Intent quality collapses buildOrderIntent's many refusal reasons
\*     into the classes the invariants name: good / noTriggers /
\*     wrongStop / nonReduce / overCap (caps covers allowlist, leverage
\*     hard cap, and max position — all checked in the same builder and
\*     rechecked by the guard). Prices/sizes are not modeled; tick/lot
\*     rounding correctness is pure-function territory (unit tests).
\*   - Entry status is the hl_live_orders ledger view of the one cloid:
\*     none -> open (resting) / filled / partial / rejected -> cancelled.
\*
\* Constant Guarded selects the variant:
\*   TRUE  = production shape: guard refuses unarmed/keyless/off-cap
\*           requests, the ledger PK insert suppresses a second live
\*           submit of the same cloid in this run, submit rechecks
\*           armed+keys, reconcile books the venue outcome verbatim,
\*           and the kill switch cancels only resting unfilled entries
\*           (ticks cannot finish while a kill cancellation is owed).
\*   FALSE = unguarded shape: guard always passes, the ledger insert is
\*           ignored, submit fires regardless of armed/keys, reconcile
\*           books "filled" no matter what the venue said, and the kill
\*           pass cancels FILLED entries while resting ones are left.
\*
\* Invariants (the promises):
\*   NeverSubmitWhenUnarmedOrKeyless - no submit while disarmed or the
\*           env key pair is missing/invalid
\*   NoDuplicateLiveSubmit     - the same cloid is never submitted while
\*           a previous submit of it is live (resting/filled/partial)
\*   TriggersAttachedWithEntry - every submitted entry carries its
\*           triggers (stop + TP rung) in the same batch
\*   ReduceOnlyTriggers        - submitted triggers are reduce-only
\*   StopOnCorrectSide         - the stop sits on the loss side of entry
\*   AllowlistAndCapsRespected - submitted coin/leverage/notional are
\*           inside the allowlist and caps
\*   KillSwitchCancelsResting  - a tick run never ends owing a kill-switch
\*           cancellation of a resting unfilled entry
\*   KillNeverCancelsFilled    - the kill pass never cancels a filled entry
\*   ReconcileMatchesVenue     - reconciled status equals the venue outcome
\*           (filled / resting / partial / rejected), never upgraded

CONSTANT Guarded
CONSTANTS Ticks

VARIABLES pc, isArmed, hasKeys, entryStatus, ledgerReserved,
          venueOutcome, trigCount, stopSideOk, reduceOnlyOk, capsOk,
          guardPassed, submitted, armedAtSubmit, keysAtSubmit,
          submitWhileLive, reconStatus, reconDone,
          killOwed, filledCancelled

vars == <<pc, isArmed, hasKeys, entryStatus, ledgerReserved,
          venueOutcome, trigCount, stopSideOk, reduceOnlyOk, capsOk,
          guardPassed, submitted, armedAtSubmit, keysAtSubmit,
          submitWhileLive, reconStatus, reconDone,
          killOwed, filledCancelled>>

AllDone == \A t \in Ticks : pc[t] = "done"
LiveStatus == entryStatus \in {"open", "filled", "partial"}
CanFinish == ~Guarded \/ ~killOwed

Init ==
  /\ isArmed \in BOOLEAN
  /\ hasKeys \in BOOLEAN
  /\ entryStatus = "none"
  /\ ledgerReserved = FALSE
  /\ pc = [t \in Ticks |-> "build"]
  /\ venueOutcome = [t \in Ticks |-> "none"]
  /\ trigCount = [t \in Ticks |-> 0]
  /\ stopSideOk = [t \in Ticks |-> FALSE]
  /\ reduceOnlyOk = [t \in Ticks |-> FALSE]
  /\ capsOk = [t \in Ticks |-> FALSE]
  /\ guardPassed = [t \in Ticks |-> FALSE]
  /\ submitted = [t \in Ticks |-> FALSE]
  /\ armedAtSubmit = [t \in Ticks |-> FALSE]
  /\ keysAtSubmit = [t \in Ticks |-> FALSE]
  /\ submitWhileLive = [t \in Ticks |-> FALSE]
  /\ reconStatus = [t \in Ticks |-> "none"]
  /\ reconDone = [t \in Ticks |-> FALSE]
  /\ killOwed = FALSE
  /\ filledCancelled = FALSE

\* --- buildOrderIntent: validated intent (or a refused-quality class) ---
Build(t) ==
  /\ pc[t] = "build"
  /\ \E q \in (IF Guarded THEN {"good"}
               ELSE {"good", "noTriggers", "wrongStop", "nonReduce", "overCap"}) :
       /\ trigCount' = [trigCount EXCEPT ![t] = IF q = "noTriggers" THEN 0 ELSE 2]
       /\ stopSideOk' = [stopSideOk EXCEPT ![t] = q # "wrongStop"]
       /\ reduceOnlyOk' = [reduceOnlyOk EXCEPT ![t] = q # "nonReduce"]
       /\ capsOk' = [capsOk EXCEPT ![t] = q # "overCap"]
       /\ pc' = [pc EXCEPT ![t] = "guard"]
  /\ UNCHANGED <<isArmed, hasKeys, entryStatus, ledgerReserved,
                 venueOutcome, guardPassed, submitted, armedAtSubmit,
                 keysAtSubmit, submitWhileLive, reconStatus, reconDone,
                 killOwed, filledCancelled>>

\* --- evaluateLiveGuard on the tick's flag snapshot (+ env pair) ---
\* Live mode: the 4-way interlock (enabled, dry_run off, armed, paper off)
\* plus the allowlist/leverage/notional rails; env keys gate the tick
\* before any row is processed (resolveTickLiveGate). A refusal ends the
\* tick for this intent — nothing is inserted or submitted.
Guard(t) ==
  /\ pc[t] = "guard"
  /\ guardPassed' = [guardPassed EXCEPT ![t] =
        IF Guarded THEN (isArmed /\ hasKeys /\ capsOk[t]) ELSE TRUE]
  /\ pc' = [pc EXCEPT ![t] =
        IF Guarded /\ ~(isArmed /\ hasKeys /\ capsOk[t])
        THEN (IF CanFinish THEN "done" ELSE "guard")
        ELSE "ledger"]
  /\ UNCHANGED <<isArmed, hasKeys, entryStatus, ledgerReserved,
                 venueOutcome, trigCount, stopSideOk, reduceOnlyOk, capsOk,
                 submitted, armedAtSubmit, keysAtSubmit, submitWhileLive,
                 reconStatus, reconDone, killOwed, filledCancelled>>

\* --- ledger insert: INSERT OR IGNORE on the entry-cloid PK, pre-submit ---
LedgerInsertFixed(t) ==
  /\ pc[t] = "ledger"
  /\ Guarded
  /\ ~ledgerReserved
  /\ ledgerReserved' = TRUE
  /\ pc' = [pc EXCEPT ![t] = "submit"]
  /\ UNCHANGED <<isArmed, hasKeys, entryStatus, venueOutcome, trigCount,
                 stopSideOk, reduceOnlyOk, capsOk, guardPassed, submitted,
                 armedAtSubmit, keysAtSubmit, submitWhileLive, reconStatus,
                 reconDone, killOwed, filledCancelled>>

LedgerSkipDuplicate(t) ==
  /\ pc[t] = "ledger"
  /\ Guarded
  /\ ledgerReserved
  /\ CanFinish
  /\ pc' = [pc EXCEPT ![t] = "done"]
  /\ UNCHANGED <<isArmed, hasKeys, entryStatus, ledgerReserved,
                 venueOutcome, trigCount, stopSideOk, reduceOnlyOk, capsOk,
                 guardPassed, submitted, armedAtSubmit, keysAtSubmit,
                 submitWhileLive, reconStatus, reconDone, killOwed,
                 filledCancelled>>

LedgerInsertBuggy(t) ==
  /\ pc[t] = "ledger"
  /\ ~Guarded
  /\ ledgerReserved' = TRUE
  /\ pc' = [pc EXCEPT ![t] = "submit"]
  /\ UNCHANGED <<isArmed, hasKeys, entryStatus, venueOutcome, trigCount,
                 stopSideOk, reduceOnlyOk, capsOk, guardPassed, submitted,
                 armedAtSubmit, keysAtSubmit, submitWhileLive, reconStatus,
                 reconDone, killOwed, filledCancelled>>

\* --- transport submit: updateLeverage + positionTpsl batch to the venue ---
\* Fixed: the per-row guard recheck (livePreSubmitRefusal) plus the armed/
\* keys recheck must still hold at submit time; a disarm that landed after
\* this tick's guard refuses the submit (SubmitRefused) instead of firing.
Submit(t) ==
  /\ pc[t] = "submit"
  /\ (~Guarded \/ (guardPassed[t] /\ isArmed /\ hasKeys))
  /\ \E o \in {"filled", "resting", "partial", "rejected"} :
       /\ venueOutcome' = [venueOutcome EXCEPT ![t] = o]
       /\ submitted' = [submitted EXCEPT ![t] = TRUE]
       /\ armedAtSubmit' = [armedAtSubmit EXCEPT ![t] = isArmed]
       /\ keysAtSubmit' = [keysAtSubmit EXCEPT ![t] = hasKeys]
       /\ submitWhileLive' = [submitWhileLive EXCEPT ![t] = LiveStatus]
       /\ entryStatus' = IF o = "filled" THEN "filled"
                         ELSE IF o = "resting" THEN "open"
                         ELSE IF o = "partial" THEN "partial"
                         ELSE "rejected"
       /\ pc' = [pc EXCEPT ![t] = "reconcile"]
  /\ UNCHANGED <<isArmed, hasKeys, ledgerReserved, trigCount, stopSideOk,
                 reduceOnlyOk, capsOk, guardPassed, reconStatus, reconDone,
                 killOwed, filledCancelled>>

SubmitRefused(t) ==
  /\ pc[t] = "submit"
  /\ Guarded
  /\ ~(guardPassed[t] /\ isArmed /\ hasKeys)
  /\ CanFinish
  /\ pc' = [pc EXCEPT ![t] = "done"]
  /\ UNCHANGED <<isArmed, hasKeys, entryStatus, ledgerReserved,
                 venueOutcome, trigCount, stopSideOk, reduceOnlyOk, capsOk,
                 guardPassed, submitted, armedAtSubmit, keysAtSubmit,
                 submitWhileLive, reconStatus, reconDone, killOwed,
                 filledCancelled>>

\* --- reconcile: per-tick venue diff + status write-back ---
Reconcile(t) ==
  /\ pc[t] = "reconcile"
  /\ CanFinish
  /\ reconStatus' = [reconStatus EXCEPT ![t] =
        IF Guarded THEN venueOutcome[t] ELSE "filled"]
  /\ reconDone' = [reconDone EXCEPT ![t] = TRUE]
  /\ pc' = [pc EXCEPT ![t] = "done"]
  /\ UNCHANGED <<isArmed, hasKeys, entryStatus, ledgerReserved,
                 venueOutcome, trigCount, stopSideOk, reduceOnlyOk, capsOk,
                 guardPassed, submitted, armedAtSubmit, keysAtSubmit,
                 submitWhileLive, killOwed, filledCancelled>>

\* --- operator kill switch: disarm the deployed profile ---
\* A fresh tick/process view (new loaded profile), so another in-flight
\* tick may still be mid-submit; if a resting entry exists, its
\* cancellation is owed until the kill pass runs.
Disarm ==
  /\ isArmed
  /\ \E t \in Ticks : pc[t] # "done"
  /\ isArmed' = FALSE
  /\ killOwed' = (killOwed \/ (entryStatus = "open"))
  /\ UNCHANGED <<pc, hasKeys, entryStatus, ledgerReserved, venueOutcome,
                 trigCount, stopSideOk, reduceOnlyOk, capsOk, guardPassed,
                 submitted, armedAtSubmit, keysAtSubmit, submitWhileLive,
                 reconStatus, reconDone, filledCancelled>>

\* --- kill-switch pass: cancel resting UNFILLED entry groups by cloid ---
KillCancelFixed(t) ==
  /\ Guarded
  /\ ~isArmed
  /\ killOwed
  /\ entryStatus = "open"
  /\ entryStatus' = "cancelled"
  /\ killOwed' = FALSE
  /\ UNCHANGED <<pc, isArmed, hasKeys, ledgerReserved, venueOutcome,
                 trigCount, stopSideOk, reduceOnlyOk, capsOk, guardPassed,
                 submitted, armedAtSubmit, keysAtSubmit, submitWhileLive,
                 reconStatus, reconDone, filledCancelled>>

\* Buggy shape: the kill pass cancels a FILLED entry and never the resting
\* one (killOwed stays set; ticks finish anyway — no CanFinish gate).
KillCancelBuggy(t) ==
  /\ ~Guarded
  /\ ~isArmed
  /\ entryStatus = "filled"
  /\ entryStatus' = "cancelled"
  /\ filledCancelled' = TRUE
  /\ UNCHANGED <<pc, isArmed, hasKeys, ledgerReserved, venueOutcome,
                 trigCount, stopSideOk, reduceOnlyOk, capsOk, guardPassed,
                 submitted, armedAtSubmit, keysAtSubmit, submitWhileLive,
                 reconStatus, reconDone, killOwed>>

Finished == AllDone /\ ~killOwed /\ UNCHANGED vars

Next ==
  \/ \E t \in Ticks : Build(t)
  \/ \E t \in Ticks : Guard(t)
  \/ \E t \in Ticks : LedgerInsertFixed(t)
  \/ \E t \in Ticks : LedgerSkipDuplicate(t)
  \/ \E t \in Ticks : LedgerInsertBuggy(t)
  \/ \E t \in Ticks : Submit(t)
  \/ \E t \in Ticks : SubmitRefused(t)
  \/ \E t \in Ticks : Reconcile(t)
  \/ Disarm
  \/ \E t \in Ticks : KillCancelFixed(t)
  \/ \E t \in Ticks : KillCancelBuggy(t)
  \/ Finished

Spec == Init /\ [][Next]_vars

\* ----------------------------- invariants -----------------------------
TypeOK ==
  /\ isArmed \in BOOLEAN
  /\ hasKeys \in BOOLEAN
  /\ entryStatus \in {"none", "open", "filled", "partial", "rejected", "cancelled"}
  /\ ledgerReserved \in BOOLEAN
  /\ \A t \in Ticks : pc[t] \in {"build", "guard", "ledger", "submit",
                                 "reconcile", "done"}
  /\ \A t \in Ticks : venueOutcome[t] \in {"none", "filled", "resting",
                                           "partial", "rejected"}
  /\ \A t \in Ticks : trigCount[t] \in {0, 2}
  /\ \A t \in Ticks : stopSideOk[t] \in BOOLEAN
  /\ \A t \in Ticks : reduceOnlyOk[t] \in BOOLEAN
  /\ \A t \in Ticks : capsOk[t] \in BOOLEAN
  /\ \A t \in Ticks : guardPassed[t] \in BOOLEAN
  /\ \A t \in Ticks : submitted[t] \in BOOLEAN
  /\ \A t \in Ticks : armedAtSubmit[t] \in BOOLEAN
  /\ \A t \in Ticks : keysAtSubmit[t] \in BOOLEAN
  /\ \A t \in Ticks : submitWhileLive[t] \in BOOLEAN
  /\ \A t \in Ticks : reconStatus[t] \in {"none", "filled", "resting",
                                          "partial", "rejected"}
  /\ \A t \in Ticks : reconDone[t] \in BOOLEAN
  /\ killOwed \in BOOLEAN
  /\ filledCancelled \in BOOLEAN

NeverSubmitWhenUnarmedOrKeyless ==
  \A t \in Ticks : submitted[t] => (armedAtSubmit[t] /\ keysAtSubmit[t])

NoDuplicateLiveSubmit ==
  \A t \in Ticks : ~submitWhileLive[t]

TriggersAttachedWithEntry ==
  \A t \in Ticks : submitted[t] => trigCount[t] = 2

ReduceOnlyTriggers ==
  \A t \in Ticks : submitted[t] => reduceOnlyOk[t]

StopOnCorrectSide ==
  \A t \in Ticks : submitted[t] => stopSideOk[t]

AllowlistAndCapsRespected ==
  \A t \in Ticks : submitted[t] => capsOk[t]

KillSwitchCancelsResting == AllDone => ~killOwed

KillNeverCancelsFilled == ~filledCancelled

ReconcileMatchesVenue ==
  \A t \in Ticks : reconDone[t] => reconStatus[t] = venueOutcome[t]

=============================================================================

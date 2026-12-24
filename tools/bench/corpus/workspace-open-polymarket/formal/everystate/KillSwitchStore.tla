---- MODULE KillSwitchStore ----
\* Kill-switch durable-document race (F2 / F8 / F1) in open-polymarket.
\*
\* Promise modeled here: ONE durable kill-switch document is shared by two
\* service instances (dashboard and trading build separate instances, each
\* with its own in-memory Ref, over the same store). Once that document is
\* KILLED, no healthy-metrics write from the other instance may silently
\* resurrect it to ACTIVE; in live mode only an explicit owner Activate
\* step may do that.
\*
\* What each step stands for in the code:
\*   Load(a)          refreshKillSwitchState (kill-switch-metrics.ts:25-33,
\*                    called first by killImpl/activateImpl/
\*                    updateKillSwitchMetrics/isTradingAllowedImpl):
\*                    store.load() of the durable document into the
\*                    instance's in-memory Ref. view[a] below is that Ref
\*                    snapshot; it goes stale the moment another instance
\*                    saves.
\*   SaveMetrics(a)   updateKillSwitchMetrics healthy-metrics persist
\*                    (kill-switch-metrics.ts:167-178): the next document is
\*                    computed ONLY from the loaded snapshot view[a] and
\*                    whole-document saved. Healthy metrics on an ACTIVE
\*                    snapshot save ACTIVE again; on a KILLED snapshot in
\*                    live mode they hold KILLED (docs/state-machines.md
\*                    section 1, K5/F1: live never auto-resumes on metrics);
\*                    on a REVIEW snapshot they hold (metrics never
\*                    auto-clears REVIEW, kill-switch-metrics.ts:47-54).
\*                    The compute between Load and Save is a pure function
\*                    of view[a], so it is folded into the Save step; the
\*                    Load/Save split is what exposes the interleaving.
\*                    Paper mode (Live = FALSE, not gated here) abstracts
\*                    the day-rolled recovery: healthy metrics on KILLED
\*                    save ACTIVE (kill-switch-metrics.ts:167-176 applied
\*                    to paper, gated by the same-day hold at :151-166 and
\*                    by isTradingAllowedImpl's !live checks).
\*                    Gap vs code: updateKillSwitchMetrics takes no live
\*                    parameter (kill-switch-metrics.ts:35-40), so its
\*                    day-rolled healthy branch (:167-176) is mode-blind;
\*                    the live hold modeled here is the documented K5
\*                    contract (docs/state-machines.md section 1), which
\*                    is stronger than that function alone. Recorded as a
\*                    finding in formal/README.md, not fixed here.
\*   SaveKill(a)      killImpl (kill-switch.ts:225-238): next document is
\*                    KILLED with reason/triggeredAt set and reviewUntil
\*                    cleared (K1). A kill on an already-KILLED snapshot is
\*                    an error in code (KillSwitchAlreadyActiveError) and
\*                    saves nothing; modeled as saving the snapshot back.
\*   SaveActivate(a)  activateImpl (kill-switch.ts:275-284): next document
\*                    is ACTIVE with reason/triggeredAt/reviewUntil
\*                    cleared (K3), whole-document saved.
\*
\* Actors are operations, each run once: MetricsWrite runs on InstanceB
\* (the second, stale-Ref instance), Kill and Activate on InstanceA --
\* the F2 shape (operator kill from one instance vs healthy metrics from
\* the other). Breaching metrics, startReview, reset, isTradingAllowed's
\* paper auto-recovery edges and persistence failures are not modeled;
\* see formal/README.md "honest scope".
\*
\* LockEnabled models the serialized-store discipline: Load acquires the
\* shared store lock and Save releases it, so no other actor can Load
\* while one transaction (load-refresh -> compute -> persist) is in
\* flight. NOTE the gap this exposes: src/storage/store-lock.ts
\* serializedKillSwitchStore wraps each load/save in the permit
\* INDIVIDUALLY (store-lock.ts:27-29); it does not hold the permit across
\* a whole refresh->persist sequence. LockEnabled = TRUE therefore
\* models the discipline the F2 fix description requires ("a transition
\* completes or never starts", docs/state-machines.md section 1), i.e.
\* holding the permit across the operation -- not the literal per-call
\* wrapping on main. With LockEnabled = FALSE the three transactions
\* interleave freely, which is exactly the per-call-wrapping behavior.
\*
\* The document is abstracted to its state plus which optional fields are
\* present (hasReason/hasTriggeredAt/hasReviewUntil), mirroring
\* KillSwitchStateData's optional fields (kill-switch-store.ts:11-19).
\* Metric values, timestamps and lastStateChange do not affect the
\* transitions modeled and are omitted.

EXTENDS Naturals, TLC

CONSTANTS
  Actors,       \* {Metrics, Kill, Activate}
  Live,         \* TRUE: live mode (gated configs); FALSE: paper (see above)
  LockEnabled   \* TRUE: load..save serialized under the store lock

NoHolder == "NONE"

\* InstanceB is the second service instance (stale Ref); InstanceA hosts
\* the operator Kill/Activate operations.
InstanceOf ==
  [Metrics |-> "InstanceB", Kill |-> "InstanceA", Activate |-> "InstanceA"]

VARIABLES
  durable,          \* the one shared durable kill-switch document
  pc,               \* per-actor stage: idle|loaded|saved
  view,             \* per-actor snapshot taken at Load (the instance Ref)
  lockHolder,       \* actor holding the store lock, or NoHolder
  everKilled,       \* TRUE once durable has been KILLED (monotone)
  everBlocked,      \* TRUE once durable has been KILLED or REVIEW (monotone)
  activateRevoked   \* TRUE after an Activate save; cleared by a Kill save

vars == <<durable, pc, view, lockHolder, everKilled, everBlocked, activateRevoked>>

Stages == {"idle", "loaded", "saved"}

ActiveDoc ==
  [state |-> "ACTIVE", hasReason |-> FALSE,
   hasTriggeredAt |-> FALSE, hasReviewUntil |-> FALSE]

KilledDoc ==
  [state |-> "KILLED", hasReason |-> TRUE,
   hasTriggeredAt |-> TRUE, hasReviewUntil |-> FALSE]

ReviewDoc ==
  [state |-> "REVIEW", hasReason |-> FALSE,
   hasTriggeredAt |-> FALSE, hasReviewUntil |-> TRUE]

\* freshInitialState (kill-switch.ts:55-67): live starts REVIEW with a
\* reviewUntil deadline one review period out; paper starts ACTIVE.
InitialDoc ==
  IF Live
  THEN ReviewDoc
  ELSE ActiveDoc

Docs == {ActiveDoc, KilledDoc, ReviewDoc, InitialDoc}

Init ==
  /\ durable = InitialDoc
  /\ pc = [a \in Actors |-> "idle"]
  /\ view = [a \in Actors |-> InitialDoc]
  /\ lockHolder = NoHolder
  /\ everKilled = FALSE
  /\ everBlocked = (InitialDoc.state /= "ACTIVE")
  /\ activateRevoked = FALSE

\* refreshKillSwitchState: load the durable document into the Ref.
Load(a) ==
  /\ pc[a] = "idle"
  /\ (~LockEnabled \/ lockHolder = NoHolder)
  /\ view' = [view EXCEPT ![a] = durable]
  /\ pc' = [pc EXCEPT ![a] = "loaded"]
  /\ lockHolder' = IF LockEnabled THEN a ELSE lockHolder
  /\ UNCHANGED <<durable, everKilled, everBlocked, activateRevoked>>

\* Healthy-metrics next document, computed from the loaded snapshot only.
MetricsNext(v) ==
  IF (v.state = "KILLED" /\ Live) THEN v
  ELSE IF (v.state = "KILLED" /\ ~Live) THEN ActiveDoc
  ELSE v

\* updateKillSwitchMetrics healthy persist (see header).
SaveMetrics ==
  /\ pc["Metrics"] = "loaded"
  /\ durable' = MetricsNext(view["Metrics"])
  /\ pc' = [pc EXCEPT !["Metrics"] = "saved"]
  /\ lockHolder' = IF LockEnabled THEN NoHolder ELSE lockHolder
  /\ UNCHANGED <<view, everKilled, everBlocked, activateRevoked>>

\* killImpl persist. Already-KILLED snapshots error without saving in
\* code; saving the snapshot back has the same durable outcome.
SaveKill ==
  /\ pc["Kill"] = "loaded"
  /\ durable' = IF view["Kill"].state = "KILLED" THEN view["Kill"] ELSE KilledDoc
  /\ pc' = [pc EXCEPT !["Kill"] = "saved"]
  /\ lockHolder' = IF LockEnabled THEN NoHolder ELSE lockHolder
  /\ everKilled' = TRUE
  /\ everBlocked' = TRUE
  /\ activateRevoked' = FALSE
  /\ UNCHANGED <<view>>

\* activateImpl persist (idempotent no-op on ACTIVE in code; saving the
\* ACTIVE document has the same durable outcome).
SaveActivate ==
  /\ pc["Activate"] = "loaded"
  /\ durable' = ActiveDoc
  /\ pc' = [pc EXCEPT !["Activate"] = "saved"]
  /\ lockHolder' = IF LockEnabled THEN NoHolder ELSE lockHolder
  /\ activateRevoked' = TRUE
  /\ UNCHANGED <<view, everKilled, everBlocked>>

Next ==
  \/ (\E a \in Actors : Load(a))
  \/ SaveMetrics
  \/ SaveKill
  \/ SaveActivate

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ durable \in Docs
  /\ pc \in [Actors -> Stages]
  /\ view \in [Actors -> Docs]
  /\ lockHolder \in Actors \cup {NoHolder}
  /\ everKilled \in BOOLEAN
  /\ everBlocked \in BOOLEAN
  /\ activateRevoked \in BOOLEAN

\* K1/K2 field shape on the durable document: KILLED carries reason and
\* triggeredAt; REVIEW carries reviewUntil (fresh live includes a deadline,
\* and legacy REVIEW rows are migrated to one at decode).
Shape ==
  /\ (durable.state = "KILLED" =>
        (durable.hasReason /\ durable.hasTriggeredAt))
  /\ (durable.state = "REVIEW" =>
        durable.hasReviewUntil)

\* Once the durable document has been KILLED, it is never ACTIVE again
\* without an Activate save intervening. (Live-scoped: paper's day-rolled
\* metrics recovery legitimately returns KILLED -> ACTIVE without an
\* Activate -- kill-switch-metrics.ts:167-176 -- and the gated configs
\* all pin Live = TRUE.)
DurableKillStable ==
  (Live /\ everKilled /\ ~activateRevoked) => durable.state /= "ACTIVE"

\* Live never leaves KILLED/REVIEW for ACTIVE except via Activate:
\* metrics writes hold both states in live mode (K5, docs section 1).
LiveNoAutoResume ==
  (Live /\ everBlocked /\ ~activateRevoked) => durable.state /= "ACTIVE"

====

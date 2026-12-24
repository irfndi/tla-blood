---- MODULE SameWindowStore ----
\* Same-window reservation race (F4) in open-polymarket.
\*
\* Promise modeled here: with a per-window cap of 1, at most one same-window
\* reservation is granted AND every granted reservation survives in the
\* durable portfolio blob.
\*
\* What each step stands for in the code:
\*   Load(a)        node-store.ts loadState(): SELECT the portfolio JSON blob
\*                  into memory (createSqlitePortfolioStateStore.execute).
\*   CheckGrant(a)  portfolio-state.ts applyReserve (~212-246): the loaded
\*                  snapshot has < Cap same-window entries, so the command
\*                  returns {kind:"reserved"} and the caller proceeds to place
\*                  the order. The decision reads ONLY the loaded snapshot.
\*   CheckReject(a) applyReserve's window_limit branch: snapshot count >= Cap.
\*   SaveGrant(a)   node-store.ts saveState(): INSERT OR REPLACE the whole
\*                  JSON blob with the in-memory transition state
\*                  (snapshot \cup {a}). A concurrent actor's grant that was
\*                  never in this snapshot is overwritten.
\*   SaveReject(a)  execute() still calls saveState(transition.state) when
\*                  the result is window_limit, so a rejected actor also
\*                  whole-blob REPLACEs with its (possibly stale) snapshot.
\*
\* LockEnabled models serializing load->check->save into one indivisible
\* step (the discipline the old DO command handling provided and that an
\* async load-apply-save loses): Load acquires the lock, Save/CheckReject
\* release it, and no other actor can Load while it is held. With
\* LockEnabled = FALSE the three big load->check->save phases of three
\* concurrent placements (orchestrator.ts runs market cycles with
\* concurrency:"unbounded") interleave freely.
\*
\* Deliberately NOT modeled in this PR: the kill-switch row (a different
\* store key, with its own Ref+persist discipline in kill-switch.ts /
\* kill-switch-metrics.ts). Adding a Kill vs MetricsWrite pair over that
\* row is left to a follow-up spec; see formal/README.md.

EXTENDS Naturals, TLC, FiniteSets

CONSTANTS
  Actors,       \* the three concurrent reservers: {ReserveA, ReserveB, ReserveC}
  Cap,          \* same-window cap; cfg pins Cap = 1
  LockEnabled   \* TRUE: load..save serialized under a lock; FALSE: interleaved

NoHolder == "NONE"

VARIABLES
  durable,      \* set of actor ids in the persisted portfolio blob (this window)
  granted,      \* actor ids told {kind:"reserved"} so far
  pc,           \* per-actor stage: idle|loaded|checked|saved|rejected|rejectedSaved
  view,         \* per-actor snapshot taken at Load time
  lockHolder    \* actor holding the load..save lock, or NoHolder

vars == <<durable, granted, pc, view, lockHolder>>

Stages == {"idle", "loaded", "checked", "saved", "rejected", "rejectedSaved"}

Init ==
  /\ durable = {}
  /\ granted = {}
  /\ pc = [a \in Actors |-> "idle"]
  /\ view = [a \in Actors |-> {}]
  /\ lockHolder = NoHolder

\* loadState(): snapshot the durable blob; acquire the lock if enabled.
Load(a) ==
  /\ pc[a] = "idle"
  /\ (~LockEnabled \/ lockHolder = NoHolder)
  /\ view' = [view EXCEPT ![a] = durable]
  /\ pc' = [pc EXCEPT ![a] = "loaded"]
  /\ lockHolder' = IF LockEnabled THEN a ELSE lockHolder
  /\ UNCHANGED <<durable, granted>>

\* applyReserve granted branch, decided on the stale snapshot view[a].
CheckGrant(a) ==
  /\ pc[a] = "loaded"
  /\ Cardinality(view[a]) < Cap
  /\ granted' = granted \cup {a}
  /\ pc' = [pc EXCEPT ![a] = "checked"]
  /\ UNCHANGED <<durable, view, lockHolder>>

\* applyReserve window_limit branch, decided on the stale snapshot view[a].
\* Releasing the lock here is safe only in the locked model; the rejecting
\* actor still whole-blob saves its stale snapshot next (SaveReject).
CheckReject(a) ==
  /\ pc[a] = "loaded"
  /\ Cardinality(view[a]) >= Cap
  /\ pc' = [pc EXCEPT ![a] = "rejected"]
  /\ lockHolder' = IF LockEnabled THEN NoHolder ELSE lockHolder
  /\ UNCHANGED <<durable, granted, view>>

\* saveState(): whole-blob REPLACE with the snapshot plus this grant.
SaveGrant(a) ==
  /\ pc[a] = "checked"
  /\ durable' = view[a] \cup {a}
  /\ pc' = [pc EXCEPT ![a] = "saved"]
  /\ lockHolder' = IF LockEnabled THEN NoHolder ELSE lockHolder
  /\ UNCHANGED <<granted, view>>

\* saveState() after a window_limit: whole-blob REPLACE with the snapshot.
SaveReject(a) ==
  /\ pc[a] = "rejected"
  /\ durable' = view[a]
  /\ pc' = [pc EXCEPT ![a] = "rejectedSaved"]
  /\ UNCHANGED <<granted, view, lockHolder>>

Next ==
  \E a \in Actors :
    Load(a) \/ CheckGrant(a) \/ CheckReject(a) \/ SaveGrant(a) \/ SaveReject(a)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ durable \in SUBSET Actors
  /\ granted \in SUBSET Actors
  /\ pc \in [Actors -> Stages]
  /\ view \in [Actors -> SUBSET Actors]
  /\ lockHolder \in Actors \cup {NoHolder}

\* The persisted blob never holds more than Cap same-window reservations.
CapRespected == Cardinality(durable) <= Cap

\* Every grant that has completed its save is still in the durable blob.
\* (A grant in flight between CheckGrant and SaveGrant is not yet saved,
\* so the implication is restricted to pc = "saved": that is exactly the
\* lost-update window. In the unlocked model two actors both grant from
\* empty snapshots; both save; the second whole-blob REPLACE leaves only
\* its own id, so the first saved grant is gone from durable -- while two
\* orders were already told "reserved".)
NoLostGrant ==
  \A a \in Actors : (a \in granted /\ pc[a] = "saved") => a \in durable

====

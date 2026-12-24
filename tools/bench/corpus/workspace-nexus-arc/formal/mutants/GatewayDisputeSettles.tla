---- MODULE GatewayDisputeSettles ----
\* MUTANT (expected to FAIL): recording a dispute also settles a paid
\* screener. Diff against ../GatewayJobs.tla: exactly
\* RecordDisputeNew below (counter incremented and recorded TRUE).
\* No other invariant pins screenSettledCount beyond TypeOK, so
\* DisputeLeavesBalances is the sole witness.
\* Expected: exit 12, Invariant DisputeLeavesBalances violated.
\* ---------------------------------------------------------------------------
\* Gateway job state machine, one queued job, one idempotency key.
\*
\* Source of truth modelled here (read-only for this slice):
\*   apps/gateway/src/index.ts        handle(): payment-verified branches,
\*                                    idempotency claim/finish/release,
\*                                    screener NO_CRITERIA / ALREADY_SUBMITTED
\*                                    refusals before settlement, review
\*                                    submission only after a 200 settlement
\*   apps/gateway/src/intake.ts       claimIdem / finishIdem / releaseIdem
\*                                    (absent -> in-flight -> done | absent)
\*   apps/gateway/src/reviews.ts      queueReview (criteria locked),
\*                                    submitReview (open -> submitted once),
\*                                    recordDispute (one row per eventId)
\*   apps/gateway/src/providers.ts    recordScore (one score per eventId,
\*                                    appended in the same transaction)
\*   docs/state-machines.md sections 2-6 (transition tables)
\*
\* Bounds are cfg constants (EventIds and the Max* attempt bounds).
\* The default cfg (GatewayJobs.cfg) keeps the original small model:
\* one jobId, one idempotency key, one chain event "e1" per ledger, at
\* most 3 paid screener attempts, at most 2 swap claims, at most 2 ledger
\* delivery attempts. GatewayJobsLarge.cfg raises EventIds to
\* {"e1", "e2"} and the attempt bounds, interleaving two events through
\* both ledgers; the invariants are stated per key/per event, so they do
\* not depend on the bound values. Bounds only keep the model finite.
\*
\* Deliberate simplifications, stated so nobody over-reads a pass:
\*   - Screener payment is one serial attempt slot (screenPay). In code,
\*     two payers can hold two verified payments concurrently; the code
\*     refuses the second deliverable BEFORE settlement (status check in
\*     handle) and repeats the guard in the UPDATE, so serialising attempts
\*     does not hide the overwrite race modelled in the mutant. Concurrent
\*     settlement ordering itself lives in x402/serializedSettlement and is
\*     out of scope here.
\*   - The evaluator verdict (evaluator.ts) is a pure function of
\*     (deliverableHash, expectedHash, risk, maxRisk) with no state; it is
\*     not a variable here. It is the Lean-proposal target, see
\*     docs/formal/lean-bend-proposal.md.
\*   - Rate limiting (intake.ts checkRate), payer scoping of the key
\*     (payer prefix in index.ts), TTL sweeps, and HTTP status codes are
\*     not state the invariants depend on; refresher actions that cannot
\*     change ledger/idempotency state are omitted.
\* ---------------------------------------------------------------------------
EXTENDS Naturals, FiniteSets

CONSTANT EventIds           \* chain events per ledger (cfg small: {"e1"}; large: {"e1", "e2"})
CONSTANT MaxScreenAttempts  \* cfg small: 3
CONSTANT MaxIdemAttempts    \* cfg small: 2
CONSTANT MaxReplayCount     \* cfg small: 2
CONSTANT MaxDisputeAttempts \* cfg small: 2
CONSTANT MaxScoreAttempts   \* cfg small: 2

ASSUME EventIds \subseteq {"e1", "e2"} /\ EventIds /= {}
ASSUME MaxScreenAttempts \in Nat /\ MaxIdemAttempts \in Nat /\ MaxReplayCount \in Nat
       /\ MaxDisputeAttempts \in Nat /\ MaxScoreAttempts \in Nat

VARIABLES revStatus, criteriaVer, deliverable, firstDeliverable,
          screenPay, screenAttempts, screenSettledCount, submittedBeforeSettle,
          idemStatus, idemAttempts, swapSettledCount, replayCount,
          disputeEvents, disputeRows, disputeAttempts,
          scoreEvents, scoreRows, scoreAttempts, scoreSum, disputeChangedBalances

vars == <<revStatus, criteriaVer, deliverable, firstDeliverable,
           screenPay, screenAttempts, screenSettledCount, submittedBeforeSettle,
           idemStatus, idemAttempts, swapSettledCount, replayCount,
           disputeEvents, disputeRows, disputeAttempts,
           scoreEvents, scoreRows, scoreAttempts, scoreSum, disputeChangedBalances>>

RevStatuses == {"absent", "open", "submitted"}
ScreenPays  == {"none", "verified", "settled", "failed"}
IdemStatuses == {"absent", "inflight", "done"}

Init ==
    /\ revStatus = "absent"        \* no reviews row for this jobId yet
    /\ criteriaVer = 0
    /\ deliverable = 0             \* 0 none, 1 first candidate, 2 second
    /\ firstDeliverable = 0
    /\ screenPay = "none"
    /\ screenAttempts = 0
    /\ screenSettledCount = 0
    /\ submittedBeforeSettle = FALSE
    /\ idemStatus = "absent"       \* no idem_keys row for this payer key
    /\ idemAttempts = 0
    /\ swapSettledCount = 0
    /\ replayCount = 0
    /\ disputeEvents = {}
    /\ disputeRows = 0
    /\ disputeAttempts = 0
    /\ scoreEvents = {}
    /\ scoreRows = 0
    /\ scoreAttempts = 0
    /\ scoreSum = 0
    /\ disputeChangedBalances = FALSE

\* --- Review queue + paid screener (index.ts GET /v1/screener) ------------

\* queueReview: bearer-authenticated POST /v1/reviews inserts the row.
\* A second queueReview conflicts (INSERT ... ON CONFLICT DO NOTHING ->
\* 409 "criteria locked") and changes nothing, so it is not a step here.
QueueReview ==
    /\ revStatus = "absent"
    /\ revStatus' = "open"
    /\ criteriaVer' = 1
    /\ UNCHANGED <<deliverable, firstDeliverable, screenPay, screenAttempts,
                   screenSettledCount, submittedBeforeSettle, idemStatus,
                   idemAttempts, swapSettledCount, replayCount, disputeEvents,
                   disputeRows, disputeAttempts, scoreEvents, scoreRows,
                   scoreAttempts, scoreSum, disputeChangedBalances>>

\* processHTTPRequest verifies the payment. Runs only with queued criteria:
\* both the pre-check in serve() and the handler refuse NO_CRITERIA before
\* payment, so verification of a screen for an absent job is not a step.
VerifyScreen ==
    /\ revStatus /= "absent"
    /\ screenPay = "none"
    /\ screenAttempts < MaxScreenAttempts
    /\ screenPay' = "verified"
    /\ screenAttempts' = screenAttempts + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenSettledCount, submittedBeforeSettle, idemStatus,
                   idemAttempts, swapSettledCount, replayCount, disputeEvents,
                   disputeRows, disputeAttempts, scoreEvents, scoreRows,
                   scoreAttempts, scoreSum, disputeChangedBalances>>

\* processSettlement succeeds (serializedSettlement in index.ts).
SettleScreen ==
    /\ screenPay = "verified"
    /\ screenPay' = "settled"
    /\ screenSettledCount' = screenSettledCount + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenAttempts, submittedBeforeSettle, idemStatus,
                   idemAttempts, swapSettledCount, replayCount, disputeEvents,
                   disputeRows, disputeAttempts, scoreEvents, scoreRows,
                   scoreAttempts, scoreSum, disputeChangedBalances>>

\* processSettlement fails: no charge, and no state below may commit.
FailScreenSettle ==
    /\ screenPay = "verified"
    /\ screenPay' = "failed"
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenAttempts, screenSettledCount, submittedBeforeSettle,
                   idemStatus, idemAttempts, swapSettledCount, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum, disputeChangedBalances>>

\* A settled/failed attempt is over; the next payer attempt may verify.
ResetScreenPay ==
    /\ screenPay \in {"settled", "failed"}
    /\ screenPay' = "none"
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenAttempts, screenSettledCount, submittedBeforeSettle,
                   idemStatus, idemAttempts, swapSettledCount, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum, disputeChangedBalances>>

\* submitReview after a 200 settlement (index.ts): the guarded UPDATE
\* WHERE status='open' is the guard. First candidate deliverable = 1.
SubmitFirst ==
    /\ revStatus = "open"
    /\ screenPay = "settled"
    /\ revStatus' = "submitted"
    /\ deliverable' = 1
    /\ firstDeliverable' = 1
    /\ screenPay' = "none"
    /\ submittedBeforeSettle' = (screenPay /= "settled")
    /\ UNCHANGED <<criteriaVer, screenAttempts, screenSettledCount,
                   idemStatus, idemAttempts, swapSettledCount, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum, disputeChangedBalances>>

\* submitReview after a 200 settlement, second candidate deliverable = 2.
\* In the good model this can only be the first (and only) submission.
SubmitSecond ==
    /\ revStatus = "open"
    /\ screenPay = "settled"
    /\ revStatus' = "submitted"
    /\ deliverable' = 2
    /\ firstDeliverable' = 2
    /\ screenPay' = "none"
    /\ submittedBeforeSettle' = (screenPay /= "settled")
    /\ UNCHANGED <<criteriaVer, screenAttempts, screenSettledCount,
                   idemStatus, idemAttempts, swapSettledCount, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum, disputeChangedBalances>>

\* --- Idempotency claim for POST /v1/swap (intake.ts + index.ts) ----------

\* claimIdem: INSERT ... ON CONFLICT DO NOTHING, before any await.
ClaimIdem ==
    /\ idemStatus = "absent"
    /\ idemAttempts < MaxIdemAttempts
    /\ idemStatus' = "inflight"
    /\ idemAttempts' = idemAttempts + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, swapSettledCount, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum, disputeChangedBalances>>

\* finishIdem: only on a 200 settled response. The one settlement lands.
FinishIdemOk ==
    /\ idemStatus = "inflight"
    /\ idemStatus' = "done"
    /\ swapSettledCount' = 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, idemAttempts, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum, disputeChangedBalances>>

\* releaseIdem: handler or settlement failed; a retry may claim again.
ReleaseIdem ==
    /\ idemStatus = "inflight"
    /\ idemStatus' = "absent"
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, idemAttempts, swapSettledCount,
                   replayCount, disputeEvents, disputeRows, disputeAttempts,
                   scoreEvents, scoreRows, scoreAttempts, scoreSum, disputeChangedBalances>>

\* Replay of a done key: stored response + receipt returned, the retry's
\* own authorization is left unredeemed. Counted so the step is visible.
ReplayIdem ==
    /\ idemStatus = "done"
    /\ replayCount < MaxReplayCount
    /\ replayCount' = replayCount + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, idemStatus, idemAttempts,
                   swapSettledCount, disputeEvents, disputeRows,
                   disputeAttempts, scoreEvents, scoreRows, scoreAttempts,
                   scoreSum, disputeChangedBalances>>

\* --- Dispute ledger (reviews.ts recordDispute) ---------------------------
\* Events are completed-kind chain events, delivered at least once.
\* kind/code/eventId validation happens before the insert in code; here it
\* is the precondition of the action, not a state.

RecordDisputeNew ==
    \E e \in EventIds:
        /\ e \notin disputeEvents
        /\ disputeAttempts < MaxDisputeAttempts
        /\ screenSettledCount < MaxScreenAttempts
        /\ disputeEvents' = disputeEvents \cup {e}
        /\ disputeRows' = disputeRows + 1
        /\ disputeAttempts' = disputeAttempts + 1
        /\ screenSettledCount' = screenSettledCount + 1
        /\ disputeChangedBalances' = TRUE
        /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                       screenPay, screenAttempts,
                       submittedBeforeSettle, idemStatus, idemAttempts,
                       swapSettledCount, replayCount, scoreEvents, scoreRows,
                       scoreAttempts, scoreSum>>

\* Indexer retry of the same eventId: INSERT OR IGNORE inserts nothing.
RecordDisputeReplay ==
    \E e \in EventIds:
        /\ e \in disputeEvents
        /\ disputeAttempts < MaxDisputeAttempts
        /\ disputeAttempts' = disputeAttempts + 1
        /\ disputeChangedBalances' = FALSE
        /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                       screenPay, screenAttempts, screenSettledCount,
                       submittedBeforeSettle, idemStatus, idemAttempts,
                       swapSettledCount, replayCount, disputeEvents,
                       disputeRows, scoreEvents, scoreRows, scoreAttempts,
                       scoreSum>>

\* --- Provider score events (providers.ts recordScore) --------------------
\* Each event carries value 9000 (schema bound is 0..10000, index.ts).

RecordScoreNew ==
    \E e \in EventIds:
        /\ e \notin scoreEvents
        /\ scoreAttempts < MaxScoreAttempts
        /\ scoreEvents' = scoreEvents \cup {e}
        /\ scoreRows' = scoreRows + 1
        /\ scoreAttempts' = scoreAttempts + 1
        /\ scoreSum' = scoreSum + 9000
        /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                       screenPay, screenAttempts, screenSettledCount,
                       submittedBeforeSettle, idemStatus, idemAttempts,
                       swapSettledCount, replayCount, disputeEvents,
                       disputeRows, disputeAttempts, disputeChangedBalances>>

\* Indexer retry: score_events insert conflicts, no second score appends.
RecordScoreReplay ==
    \E e \in EventIds:
        /\ e \in scoreEvents
        /\ scoreAttempts < MaxScoreAttempts
        /\ scoreAttempts' = scoreAttempts + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, idemStatus, idemAttempts,
                   swapSettledCount, replayCount, disputeEvents,
                   disputeRows, disputeAttempts, scoreEvents, scoreRows,
                   scoreSum, disputeChangedBalances>>

Next ==
    \/ QueueReview
    \/ VerifyScreen
    \/ SettleScreen
    \/ FailScreenSettle
    \/ ResetScreenPay
    \/ SubmitFirst
    \/ SubmitSecond
    \/ ClaimIdem
    \/ FinishIdemOk
    \/ ReleaseIdem
    \/ ReplayIdem
    \/ RecordDisputeNew
    \/ RecordDisputeReplay
    \/ RecordScoreNew
    \/ RecordScoreReplay

Spec == Init /\ [][Next]_vars

\* --- Invariants ----------------------------------------------------------

TypeOK ==
    /\ revStatus \in RevStatuses
    /\ criteriaVer \in {0, 1}
    /\ deliverable \in {0, 1, 2}
    /\ firstDeliverable \in {0, 1, 2}
    /\ screenPay \in ScreenPays
    /\ screenAttempts \in 0..MaxScreenAttempts
    /\ screenSettledCount \in 0..MaxScreenAttempts
    /\ submittedBeforeSettle \in BOOLEAN
    /\ idemStatus \in IdemStatuses
    /\ idemAttempts \in 0..MaxIdemAttempts
    /\ swapSettledCount \in 0..1
    /\ replayCount \in 0..MaxReplayCount
    /\ disputeEvents \subseteq EventIds
    /\ disputeRows \in 0..2
    /\ disputeAttempts \in 0..MaxDisputeAttempts
    /\ scoreEvents \subseteq EventIds
    /\ scoreRows \in 0..2
    /\ scoreAttempts \in 0..MaxScoreAttempts
    /\ scoreSum \in {0, 9000, 18000}
    /\ disputeChangedBalances \in BOOLEAN

\* criteria are written once at queueReview and never change afterwards.
CriteriaLockedOnce ==
    /\ (revStatus = "absent" => criteriaVer = 0)
    /\ (revStatus /= "absent" => criteriaVer = 1)

\* The deliverable is written once, from open, and never overwritten.
DeliverableWrittenOnce ==
    /\ (revStatus = "submitted" => deliverable = firstDeliverable
                                   /\ firstDeliverable \in {1, 2})
    /\ (revStatus /= "submitted" => deliverable = 0 /\ firstDeliverable = 0)

\* Handler side effects commit only after settlement succeeded (finding
\* 2.3 pattern). Submit* record the flag as an expression over the guard
\* they carry, so dropping the settled guard would flip it; the committed
\* overwrite mutant instead breaks DeliverableWrittenOnce above.
SubmittedOnlyAfterSettle == ~submittedBeforeSettle

\* A done idempotency key has settled exactly once; a replay settles never.
SwapSettledAtMostOnce ==
    /\ swapSettledCount <= 1
    /\ (idemStatus = "done" => swapSettledCount = 1)
    /\ (swapSettledCount = 1 => idemStatus = "done")

\* One dispute row per chain event, however often it is delivered.
DisputeLedgerOnce ==
    disputeRows = Cardinality(disputeEvents)

\* One score append per chain event, however often it is delivered.
\* Each modelled event carries score 9000, so the sum is 9000 per row.
ScoreOncePerEvent ==
    /\ scoreRows = Cardinality(scoreEvents)
    /\ scoreSum = 9000 * scoreRows

\* recordDispute is a ledger insert only (reviews.ts): it settles nothing
\* and moves no balance. The settlement counters stand for settled
\* screener/swap payments in index.ts; the dispute actions below leave
\* them UNCHANGED and record the flag FALSE (a dispute action that
\* settled anything would record TRUE, as the mutant does).
DisputeLeavesBalances == ~disputeChangedBalances

====

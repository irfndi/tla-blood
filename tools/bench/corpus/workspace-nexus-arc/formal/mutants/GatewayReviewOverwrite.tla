---- MODULE GatewayReviewOverwrite ----
\* MUTANT (expected to FAIL): the pre-fix submitReview from
\* docs/state-machines.md finding 4.1. The UPDATE had no status guard
\* (WHERE jobId=? only), so a second paid screen overwrote the first
\* deliverable. Diff against ../GatewayJobs.tla: SubmitFirst/SubmitSecond
\* drop the `revStatus = "open"` guard (keeping row-exists and
\* settled-payment guards), and firstDeliverable keeps the first value, so
\* DeliverableWrittenOnce sees the overwrite.
\* Expected: exit 12, Invariant DeliverableWrittenOnce violated.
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
\* Bounds (cfg has no constants; the bounds below are the model):
\*   one jobId, one idempotency key, one chain event "e1" for each ledger,
\*   at most 3 paid screener attempts, at most 2 swap claims, at most 2
\*   ledger delivery attempts per event. Bounds only exist to keep the
\*   model finite; the invariants are stated per key/per event, so they do
\*   not depend on the bound values.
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
EXTENDS Naturals

VARIABLES revStatus, criteriaVer, deliverable, firstDeliverable,
          screenPay, screenAttempts, screenSettledCount, submittedBeforeSettle,
          idemStatus, idemAttempts, swapSettledCount, replayCount,
          disputeEvents, disputeRows, disputeAttempts,
          scoreEvents, scoreRows, scoreAttempts, scoreSum

vars == <<revStatus, criteriaVer, deliverable, firstDeliverable,
           screenPay, screenAttempts, screenSettledCount, submittedBeforeSettle,
           idemStatus, idemAttempts, swapSettledCount, replayCount,
           disputeEvents, disputeRows, disputeAttempts,
           scoreEvents, scoreRows, scoreAttempts, scoreSum>>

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
                   scoreAttempts, scoreSum>>

\* processHTTPRequest verifies the payment. Runs only with queued criteria:
\* both the pre-check in serve() and the handler refuse NO_CRITERIA before
\* payment, so verification of a screen for an absent job is not a step.
VerifyScreen ==
    /\ revStatus /= "absent"
    /\ screenPay = "none"
    /\ screenAttempts < 3
    /\ screenPay' = "verified"
    /\ screenAttempts' = screenAttempts + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenSettledCount, submittedBeforeSettle, idemStatus,
                   idemAttempts, swapSettledCount, replayCount, disputeEvents,
                   disputeRows, disputeAttempts, scoreEvents, scoreRows,
                   scoreAttempts, scoreSum>>

\* processSettlement succeeds (serializedSettlement in index.ts).
SettleScreen ==
    /\ screenPay = "verified"
    /\ screenPay' = "settled"
    /\ screenSettledCount' = screenSettledCount + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenAttempts, submittedBeforeSettle, idemStatus,
                   idemAttempts, swapSettledCount, replayCount, disputeEvents,
                   disputeRows, disputeAttempts, scoreEvents, scoreRows,
                   scoreAttempts, scoreSum>>

\* processSettlement fails: no charge, and no state below may commit.
FailScreenSettle ==
    /\ screenPay = "verified"
    /\ screenPay' = "failed"
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenAttempts, screenSettledCount, submittedBeforeSettle,
                   idemStatus, idemAttempts, swapSettledCount, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum>>

\* A settled/failed attempt is over; the next payer attempt may verify.
ResetScreenPay ==
    /\ screenPay \in {"settled", "failed"}
    /\ screenPay' = "none"
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenAttempts, screenSettledCount, submittedBeforeSettle,
                   idemStatus, idemAttempts, swapSettledCount, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum>>

\* submitReview after a 200 settlement (index.ts): the guarded UPDATE
\* WHERE status='open' is the guard. First candidate deliverable = 1.
SubmitFirst ==
    /\ revStatus /= "absent"
    /\ screenPay = "settled"
    /\ revStatus' = "submitted"
    /\ deliverable' = 1
    /\ firstDeliverable' = (IF firstDeliverable = 0 THEN 1 ELSE firstDeliverable)
    /\ screenPay' = "none"
    /\ submittedBeforeSettle' = (screenPay /= "settled")
    /\ UNCHANGED <<criteriaVer, screenAttempts, screenSettledCount,
                   idemStatus, idemAttempts, swapSettledCount, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum>>

\* submitReview after a 200 settlement, second candidate deliverable = 2.
\* In the good model this can only be the first (and only) submission.
SubmitSecond ==
    /\ revStatus /= "absent"
    /\ screenPay = "settled"
    /\ revStatus' = "submitted"
    /\ deliverable' = 2
    /\ firstDeliverable' = (IF firstDeliverable = 0 THEN 2 ELSE firstDeliverable)
    /\ screenPay' = "none"
    /\ submittedBeforeSettle' = (screenPay /= "settled")
    /\ UNCHANGED <<criteriaVer, screenAttempts, screenSettledCount,
                   idemStatus, idemAttempts, swapSettledCount, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum>>

\* --- Idempotency claim for POST /v1/swap (intake.ts + index.ts) ----------

\* claimIdem: INSERT ... ON CONFLICT DO NOTHING, before any await.
ClaimIdem ==
    /\ idemStatus = "absent"
    /\ idemAttempts < 2
    /\ idemStatus' = "inflight"
    /\ idemAttempts' = idemAttempts + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, swapSettledCount, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum>>

\* finishIdem: only on a 200 settled response. The one settlement lands.
FinishIdemOk ==
    /\ idemStatus = "inflight"
    /\ idemStatus' = "done"
    /\ swapSettledCount' = 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, idemAttempts, replayCount,
                   disputeEvents, disputeRows, disputeAttempts, scoreEvents,
                   scoreRows, scoreAttempts, scoreSum>>

\* releaseIdem: handler or settlement failed; a retry may claim again.
ReleaseIdem ==
    /\ idemStatus = "inflight"
    /\ idemStatus' = "absent"
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, idemAttempts, swapSettledCount,
                   replayCount, disputeEvents, disputeRows, disputeAttempts,
                   scoreEvents, scoreRows, scoreAttempts, scoreSum>>

\* Replay of a done key: stored response + receipt returned, the retry's
\* own authorization is left unredeemed. Counted so the step is visible.
ReplayIdem ==
    /\ idemStatus = "done"
    /\ replayCount < 2
    /\ replayCount' = replayCount + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, idemStatus, idemAttempts,
                   swapSettledCount, disputeEvents, disputeRows,
                   disputeAttempts, scoreEvents, scoreRows, scoreAttempts,
                   scoreSum>>

\* --- Dispute ledger (reviews.ts recordDispute) ---------------------------
\* Event "e1" is a completed-kind chain event, delivered at least once.
\* kind/code/eventId validation happens before the insert in code; here it
\* is the precondition of the action, not a state.

RecordDisputeNew ==
    /\ "e1" \notin disputeEvents
    /\ disputeEvents' = disputeEvents \cup {"e1"}
    /\ disputeRows' = disputeRows + 1
    /\ disputeAttempts' = disputeAttempts + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, idemStatus, idemAttempts,
                   swapSettledCount, replayCount, scoreEvents, scoreRows,
                   scoreAttempts, scoreSum>>

\* Indexer retry of the same eventId: INSERT OR IGNORE inserts nothing.
RecordDisputeReplay ==
    /\ "e1" \in disputeEvents
    /\ disputeAttempts < 2
    /\ disputeAttempts' = disputeAttempts + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, idemStatus, idemAttempts,
                   swapSettledCount, replayCount, disputeEvents, disputeRows,
                   scoreEvents, scoreRows, scoreAttempts, scoreSum>>

\* --- Provider score events (providers.ts recordScore) --------------------
\* Event "e1" carries value 9000 (schema bound is 0..10000, index.ts).

RecordScoreNew ==
    /\ "e1" \notin scoreEvents
    /\ scoreEvents' = scoreEvents \cup {"e1"}
    /\ scoreRows' = scoreRows + 1
    /\ scoreAttempts' = scoreAttempts + 1
    /\ scoreSum' = 9000
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, idemStatus, idemAttempts,
                   swapSettledCount, replayCount, disputeEvents,
                   disputeRows, disputeAttempts>>

\* Indexer retry: score_events insert conflicts, no second score appends.
RecordScoreReplay ==
    /\ "e1" \in scoreEvents
    /\ scoreAttempts < 2
    /\ scoreAttempts' = scoreAttempts + 1
    /\ UNCHANGED <<revStatus, criteriaVer, deliverable, firstDeliverable,
                   screenPay, screenAttempts, screenSettledCount,
                   submittedBeforeSettle, idemStatus, idemAttempts,
                   swapSettledCount, replayCount, disputeEvents,
                   disputeRows, disputeAttempts, scoreEvents, scoreRows,
                   scoreSum>>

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
    /\ screenAttempts \in 0..3
    /\ screenSettledCount \in 0..3
    /\ submittedBeforeSettle \in BOOLEAN
    /\ idemStatus \in IdemStatuses
    /\ idemAttempts \in 0..2
    /\ swapSettledCount \in 0..1
    /\ replayCount \in 0..2
    /\ disputeEvents \subseteq {"e1"}
    /\ disputeRows \in 0..1
    /\ disputeAttempts \in 0..2
    /\ scoreEvents \subseteq {"e1"}
    /\ scoreRows \in 0..1
    /\ scoreAttempts \in 0..2
    /\ scoreSum \in {0, 9000}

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
    disputeRows = (IF "e1" \in disputeEvents THEN 1 ELSE 0)

\* One score append per chain event, however often it is delivered.
ScoreOncePerEvent ==
    /\ scoreRows = (IF "e1" \in scoreEvents THEN 1 ELSE 0)
    /\ scoreSum = (IF "e1" \in scoreEvents THEN 9000 ELSE 0)

====

---- MODULE NexusEscrowNegativePayout ----
\* MUTANT (expected to FAIL): FEE_BPS typo'd above 10000, so the fee
\* exceeds the budget and Budget - Fee is negative. Diff against
\* ../NexusEscrow.tla: exactly the Fee definition below. In Solidity
\* this cannot happen (uint256, and 75 bps <= budget); the signed model
\* must prove it, and AmountsNonNegative is the sole witness -- TypeOK
\* adapts to the new Fee, the split still sums to Budget, and every
\* other invariant holds.
\* Expected: exit 12, Invariant AmountsNonNegative violated.
\* ---------------------------------------------------------------------------
\* NexusJobs escrow lifecycle, one job.
\*
\* Source of truth modelled here (read-only for this slice):
\*   contracts/src/NexusJobs.sol            (Status enum + every require)
\*   docs/state-machines.md section 1       (transition table, finding 1.1)
\*
\* One job is modelled, not N: escrow balances are per-job in the contract
\* (jobs[jobId].budget), no transition in NexusJobs reads another job, so a
\* per-job invariant failure would already show at one job. Global contract
\* conservation is the sum of the per-job invariants in this module.
\*
\* Actor identity (msg.sender == client/provider/evaluator) is folded into
\* the action that only that actor may invoke, and named in each comment.
\* The checker therefore only explores steps the authorised actor can take.
\* What is NOT abstracted away: status guards, the deadline guards on
\* submit/complete, the absence of a deadline guard on fund (finding 1.2,
\* benign: claimRefund is immediately callable), and the money movement.
\*
\* Money variables are cumulative amounts paid out of escrow by this job:
\*   escrow         still held by the contract for this job
\*   toProvider     paid to provider by complete   (budget - fee)
\*   toTreasury     paid to treasury by complete   (fee)
\*   toClient       refunded to client by reject (active) or claimRefund
\* submittedLate / completedLate are history flags: they record whether a
\* submit/complete step fired at or after Expiry, so "no late payment" stays
\* a state invariant after time advances past a legitimate completion.
\* submittedAtDeadline likewise records a submit firing exactly at Expiry
\* (the strict-inequality boundary; a legal submit followed by Tick up to
\* Expiry must not trip any invariant, hence the flag over a status test).
\* ---------------------------------------------------------------------------
EXTENDS Naturals

CONSTANT Budget      \* fixed per-job budget in the model (cfg: 10000)
CONSTANT Expiry      \* expiredAt, in ticks (cfg: 2)
CONSTANT MaxTime     \* clock bound so the model is finite (cfg: Expiry+1)

ASSUME Budget \in Nat /\ Budget > 0
ASSUME Expiry \in Nat /\ MaxTime = Expiry + 1

Fee == (Budget * 10075) \div 10000   \* MUTANT: 10075 bps, fee > budget

VARIABLES status, now, providerSet, budgetSet,
          escrow, toProvider, toTreasury, toClient,
          submittedLate, completedLate, submittedAtDeadline

vars == <<status, now, providerSet, budgetSet,
          escrow, toProvider, toTreasury, toClient,
          submittedLate, completedLate, submittedAtDeadline>>

Statuses == {"Open", "Funded", "Submitted", "Completed", "Rejected", "Expired"}
Terminal == {"Completed", "Rejected", "Expired"}
Active   == {"Funded", "Submitted"}

Init ==
    /\ status = "Open"          \* createJob: evaluator /= 0, expiredAt > now
    /\ now = 0
    /\ providerSet = FALSE
    /\ budgetSet = FALSE
    /\ escrow = 0
    /\ toProvider = 0
    /\ toTreasury = 0
    /\ toClient = 0
    /\ submittedLate = FALSE
    /\ completedLate = FALSE
    /\ submittedAtDeadline = FALSE

\* block.timestamp advancing. Bounded only to keep the model finite.
Tick ==
    /\ now < MaxTime
    /\ now' = now + 1
    /\ UNCHANGED <<status, providerSet, budgetSet,
                   escrow, toProvider, toTreasury, toClient,
                   submittedLate, completedLate, submittedAtDeadline>>

\* NexusJobs.setProvider: client, Open, provider == 0, one-shot.
SetProvider ==
    /\ status = "Open"
    /\ ~providerSet
    /\ providerSet' = TRUE
    /\ UNCHANGED <<now, budgetSet, escrow, toProvider, toTreasury, toClient,
                   status, submittedLate, completedLate, submittedAtDeadline>>

\* NexusJobs.setBudget: client or provider, Open, overwrite allowed.
SetBudget ==
    /\ status = "Open"
    /\ budgetSet' = TRUE
    /\ UNCHANGED <<now, providerSet, escrow, toProvider, toTreasury, toClient,
                   status, submittedLate, completedLate, submittedAtDeadline>>

\* NexusJobs.fund: client, Open, budget /= 0 and == expectedBudget,
\* provider /= 0, pulls budget into escrow. No deadline guard in the
\* contract (docs/state-machines.md 1.2), so none here.
Fund ==
    /\ status = "Open"
    /\ providerSet
    /\ budgetSet
    /\ status' = "Funded"
    /\ escrow' = Budget
    /\ UNCHANGED <<now, providerSet, budgetSet, toProvider, toTreasury,
                   toClient, submittedLate, completedLate, submittedAtDeadline>>

\* NexusJobs.submit: provider, Funded, AND now < expiredAt (finding 1.1 fix).
Submit ==
    /\ status = "Funded"
    /\ now < Expiry
    /\ status' = "Submitted"
    /\ submittedLate' = (now >= Expiry)
    /\ submittedAtDeadline' = (now = Expiry)
    /\ UNCHANGED <<now, providerSet, budgetSet, escrow, toProvider,
                   toTreasury, toClient, completedLate>>

\* NexusJobs.complete: evaluator, Submitted, AND now < expiredAt.
\* Pays budget-fee to provider and fee to treasury; escrow drains to 0.
Complete ==
    /\ status = "Submitted"
    /\ now < Expiry
    /\ status' = "Completed"
    /\ escrow' = 0
    /\ toProvider' = Budget - Fee
    /\ toTreasury' = Fee
    /\ completedLate' = (now >= Expiry)
    /\ UNCHANGED <<now, providerSet, budgetSet, toClient, submittedLate,
                   submittedAtDeadline>>

\* NexusJobs.reject, client branch: Open -> Rejected, no funds move.
RejectOpen ==
    /\ status = "Open"
    /\ status' = "Rejected"
    /\ UNCHANGED <<now, providerSet, budgetSet, escrow, toProvider,
                   toTreasury, toClient, submittedLate, completedLate, submittedAtDeadline>>

\* NexusJobs.reject, evaluator branch: Funded/Submitted -> Rejected,
\* full budget back to client. No deadline guard in the contract, which is
\* safe: past expiry this refunds exactly like claimRefund.
RejectActive ==
    /\ status \in Active
    /\ status' = "Rejected"
    /\ escrow' = 0
    /\ toClient' = Budget
    /\ UNCHANGED <<now, providerSet, budgetSet, toProvider, toTreasury,
                   submittedLate, completedLate, submittedAtDeadline>>

\* NexusJobs.claimRefund: anyone, Funded/Submitted, now >= expiredAt,
\* full budget back to client.
ClaimRefund ==
    /\ status \in Active
    /\ now >= Expiry
    /\ status' = "Expired"
    /\ escrow' = 0
    /\ toClient' = Budget
    /\ UNCHANGED <<now, providerSet, budgetSet, toProvider, toTreasury,
                   submittedLate, completedLate, submittedAtDeadline>>

Next ==
    \/ Tick
    \/ SetProvider
    \/ SetBudget
    \/ Fund
    \/ Submit
    \/ Complete
    \/ RejectOpen
    \/ RejectActive
    \/ ClaimRefund

Spec ==
    /\ Init
    /\ [][Next]_vars
    /\ WF_vars(Tick)
    /\ WF_vars(ClaimRefund)

\* --- Invariants ---------------------------------------------------------

TypeOK ==
    /\ status \in Statuses
    /\ now \in 0..MaxTime
    /\ providerSet \in BOOLEAN
    /\ budgetSet \in BOOLEAN
    /\ escrow \in {0, Budget}
    /\ toProvider \in {0, Budget - Fee}
    /\ toTreasury \in {0, Fee}
    /\ toClient \in {0, Budget}
    /\ submittedLate \in BOOLEAN
    /\ completedLate \in BOOLEAN
    /\ submittedAtDeadline \in BOOLEAN

\* Funds are neither created nor destroyed by a job, and escrow holds the
\* budget exactly between fund and settlement.
FundsConserved ==
    /\ escrow + toProvider + toTreasury + toClient \in {0, Budget}
    /\ (status = "Open" => escrow = 0 /\ toProvider = 0
                            /\ toTreasury = 0 /\ toClient = 0)
    /\ (status \in Active => escrow = Budget /\ toProvider = 0
                                      /\ toTreasury = 0 /\ toClient = 0)

\* No double settle: the three payout channels are mutually exclusive, and
\* a terminal job holds no escrow.
NoDoubleSettle ==
    /\ (toProvider > 0 \/ toTreasury > 0 => toClient = 0 /\ escrow = 0)
    /\ (toClient > 0 => toProvider = 0 /\ toTreasury = 0 /\ escrow = 0)
    /\ (status \in Terminal => escrow = 0)
    /\ (status = "Completed" => toProvider = Budget - Fee
                                /\ toTreasury = Fee /\ toClient = 0)
    /\ (status = "Expired" => toClient = Budget /\ toProvider = 0
                              /\ toTreasury = 0)

\* Expiry/refund safety: nobody is paid for a late submit or completion
\* (finding 1.1), and an expired active job can only have paid the client.
NeverLatePaid ==
    /\ ~submittedLate
    /\ ~completedLate
    /\ (status = "Expired" => toClient = Budget)

\* Fee + payout == funded amount at EVERY state, with the split exact:
\* completion is the only payout, it is atomic in one step, and it pays
\* Budget-Fee to the provider plus Fee to the treasury (75 bps), so the
\* two always sum to the full Budget and never appear in any other
\* status. Before funding the sum is 0; while active it sits in escrow.
FeePayoutExact ==
    /\ escrow + toProvider + toTreasury + toClient \in {0, Budget}
    /\ (status = "Completed" => /\ escrow = 0
                                /\ toProvider + toTreasury = Budget)
    /\ ((toProvider + toTreasury > 0) => status = "Completed")
    /\ (status \in Active => /\ escrow = Budget
                             /\ toProvider + toTreasury = 0)

\* Amounts never go negative at any state. In NexusJobs.sol they cannot:
\* balances are uint256 and complete pays j.budget - fee with
\* fee = j.budget * 75 / 10000 <= j.budget, so the split never underflows.
AmountsNonNegative ==
    /\ escrow >= 0 /\ toProvider >= 0 /\ toTreasury >= 0
    /\ toClient >= 0 /\ now >= 0

\* Deadline boundary, exactly: Solidity submit requires
\* block.timestamp < expiredAt (strict), claimRefund requires >=.
\* A submit firing at now == Expiry is therefore impossible; reaching
\* Expiry in Funded/Submitted afterwards (via Tick) is legitimate and
\* does not trip this flag, which is recorded at submit-action time.
NeverSubmittedAtDeadline == ~submittedAtDeadline

\* Terminal jobs never produce a step that changes status or balances.
\* (Time may still pass; that is Tick, which leaves both unchanged.)
TerminalAbsorbingStep ==
    status \in Terminal =>
        /\ status' = status
        /\ escrow' = escrow
        /\ toProvider' = toProvider
        /\ toTreasury' = toTreasury
        /\ toClient' = toClient

\* --- Properties ---------------------------------------------------------

TerminalAbsorbing == [][TerminalAbsorbingStep]_vars

\* Under weak fairness on time passing and on claiming an expired refund,
\* a funded/submitted job eventually reaches a terminal status: either a
\* party settles it first, or the clock reaches expiry and the refund fires.
EventuallyTerminal ==
    (status \in Active) ~> (status \in Terminal)

====

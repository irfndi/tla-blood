---------------------------- MODULE GuardedDispatch ----------------------------
EXTENDS Integers
VARIABLES pc, x
Tasks == {"T1"}
Init == pc = [t \in Tasks |-> "a"] /\ x = 0
A1(t) == /\ pc[t] = "a" /\ x' = x + 1 /\ pc' = [pc EXCEPT ![t] = "b"]
A2(t) == /\ pc[t] = "b" /\ x' = x + 1 /\ pc' = [pc EXCEPT ![t] = "c"]
A3(t) == /\ pc[t] = "c" /\ x' = x + 1 /\ pc' = [pc EXCEPT ![t] = "done"]
A4(t) == /\ pc[t] = "done" /\ UNCHANGED <<pc, x>>
Step(t) == \/ A1(t) \/ A2(t) \/ A3(t) \/ A4(t)
Next == \E t \in Tasks : Step(t)
Spec == Init /\ [][Next]_<<pc, x>>
FairSpec == Spec /\ (\A t \in Tasks : WF_vars(Step(t)))
AllDone == \A t \in Tasks : pc[t] = "done"
Terminates == <>AllDone
====

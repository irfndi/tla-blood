---- MODULE FairnessInstance ----
EXTENDS Naturals
VARIABLE outer
---- MODULE Inner ----
VARIABLE x
Step == x < 3 /\ x' = x + 1
Fairness == WF_x(Step)
====
Svc == INSTANCE Inner WITH x <- outer
Init == outer = 0
Next == \/ Svc!Step \/ outer = 3 /\ UNCHANGED outer
Spec == Init /\ [][Next]_outer /\ Svc!Fairness
Inv == outer <= 3
====

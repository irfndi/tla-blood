---- MODULE ConstraintEnabled ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x' = x + 1
Spec == Init /\ [][Next]_x /\ WF_x(Next)
Bound == x < 3
Reach == <>(x = 3)
====

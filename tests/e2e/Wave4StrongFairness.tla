---- MODULE Wave4StrongFairness ----
EXTENDS Naturals
VARIABLES x, y
Init == x = 0 /\ y = 0
Next == \/ /\ x' = 1 - x /\ y' = y
        \/ /\ x = 0 /\ x' = 0 /\ y' = 1
Spec == Init /\ [][Next]_<<x, y>> /\ WF_<<x, y>>(Next)
Prop == <>(y = 1)
====

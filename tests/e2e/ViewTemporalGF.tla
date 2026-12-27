---- MODULE ViewTemporalGF ----
EXTENDS Naturals
VARIABLES x, y
Init == x = 0 /\ y = 0
Next == \/ x = 0 /\ y = 0 /\ x' = 1 /\ y' = 0
        \/ x = 1 /\ x' = 0 /\ y' = 1
        \/ x = 0 /\ y = 1 /\ x' = 1 /\ y' = 1
Spec == Init /\ [][Next]_<<x, y>> /\ WF_<<x, y>>(Next)
View == x
Live == []<>(y = 1)
====

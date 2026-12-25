---- MODULE ViewTemporalLive ----
\* VIEW merges (0,0) and (0,1); temporal atoms must be checked on the
\* edge successor state (0,1), not the view representative.
EXTENDS Naturals
VARIABLES x, y
Init == x = 0 /\ y = 0
Next == \/ x = 0 /\ y = 0 /\ x' = 1 /\ y' = 0
        \/ x = 1 /\ x' = 0 /\ y' = 1
        \/ x = 0 /\ y = 1 /\ x' = 1 /\ y' = 1
Spec == Init /\ [][Next]_<<x, y>> /\ WF_<<x, y>>(Next)
V == x
Live == <>(y = 1)
LeadsTo == (x = 1) ~> (y = 1)
====

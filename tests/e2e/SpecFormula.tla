---- MODULE SpecFormula ----
EXTENDS Naturals
VARIABLES a, b
Init == a = 0 /\ b = 1
Next == a < 2 /\ a' = a + 1 /\ b' = b + 1
Formula == a = 0 /\ b = 1 /\ [][Next]_<<a, b>> /\ WF_<<a, b>>(Next)
Inv == a = b - 1
====

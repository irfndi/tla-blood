---- MODULE RegisterWorkers ----
EXTENDS Naturals, TLC
VARIABLE x, y
Init == \/ (x = 0 /\ y = 0)
        \/ (x = 1 /\ y = 0)
Next == \/ (x = 0 /\ TLCSet("r", 1) /\ x' = 2 /\ y' = 0)
        \/ (x = 1 /\ TLCGet("r") = 1 /\ x' = 3 /\ y' = 1)
        \/ (x = 2 /\ x' = 2 /\ y' = 1)
        \/ (x = 3 /\ x' = 3 /\ y' = y)
Inv == x <= 3
====

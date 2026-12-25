---- MODULE TlcSetExitInv ----
EXTENDS Naturals, TLC
VARIABLE n
Init == n = 0
Next == n < 10 /\ n' = n + 1
Inv == IF n = 3 THEN TLCSet("exit", TRUE) ELSE TRUE
====

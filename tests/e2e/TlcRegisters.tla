---- MODULE TlcRegisters ----
EXTENDS Naturals, TLC
VARIABLE n
Init == n = 0
Next == n < 10 /\ n' = n + 1 /\ IF n = 3 THEN TLCSet("exit", TRUE) ELSE TRUE
Spec == Init /\ [][Next]_n
Inv == n <= 4
====

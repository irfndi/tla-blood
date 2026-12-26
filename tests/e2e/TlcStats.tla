---- MODULE TlcStats ----
EXTENDS Naturals, TLC
VARIABLE x
Init == x = 0
Next == IF x < 2 THEN x' = x + 1 ELSE UNCHANGED x
Inv == TLCGet("stats").distinct > 0 /\ TLCGet("stats").generated > 0
====

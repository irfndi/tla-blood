---- MODULE TlcRegistersGlobal ----
EXTENDS Naturals, TLC
VARIABLES x, y
Init == x = 0 /\ y = 0 /\ TLCSet(1, 0)
Next == /\ TLCSet(1, TLCGet(1) + 1)
        /\ \/ x < 3 /\ x' = x + 1 /\ y' = y
           \/ y < 2 /\ y' = y + 1 /\ x' = x
Post == TLCGet(1) = 12
====

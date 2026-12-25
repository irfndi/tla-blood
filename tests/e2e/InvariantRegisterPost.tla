---- MODULE InvariantRegisterPost ----
EXTENDS Naturals, TLC
VARIABLES x
Init == x = 0 /\ TLCSet(1, 0)
Next == x < 3 /\ x' = x + 1
Count == TLCSet(1, TLCGet(1) + 1)
Post == TLCGet(1) = 4
====

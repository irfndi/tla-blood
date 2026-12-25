---- MODULE SubsetSymbolic ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == \/ (\E s \in SUBSET (1..20) : s = {} /\ x' = 1)
        \/ (\E s \in SUBSET (1..20) : s /= {} /\ x' = 2)
        \/ (\E s \in SUBSET (1..20) : 1 \in s /\ x' = 3)
Inv == x < 3
====

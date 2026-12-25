---- MODULE FunSetSymbolic ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Inv == /\ [i \in 1..2 |-> i] \in [1..2 -> 1..2]
       /\ [i \in 1..2 |-> i] \in [1..2 -> Nat]
       /\ ({} \X Int = {})
       /\ ({} \in SUBSET (1..20))
       /\ ({1} \in SUBSET (1..20))
       /\ (\E f \in [{0} -> {1, 2}] : f[0] = 2)
====

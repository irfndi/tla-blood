---- MODULE IsFiniteSetInfinite ----
EXTENDS Integers, FiniteSets
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Inv == /\ ~IsFiniteSet(Nat)
       /\ ~IsFiniteSet(Int)
       /\ ~IsFiniteSet(STRING)
       /\ IsFiniteSet(1..3)
       /\ IsFiniteSet({})
       /\ IsFiniteSet(SUBSET {1, 2})
====
INIT Init
NEXT Next
INVARIANT Inv

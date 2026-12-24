---- MODULE BuiltinSets ----
EXTENDS Integers
VARIABLE x
Init == x = 0 /\ ("s" \in STRING) /\ Nat = Nat /\ [STRING -> {}] = {} /\ SUBSET Int \in {SUBSET Int}
Next == UNCHANGED x
Inv == TRUE
====

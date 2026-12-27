---- MODULE ChooseTupleOdd ----
EXTENDS Naturals, Sequences

VARIABLE pick

vars == <<pick>>

Init == pick = CHOOSE x \in {<<2>>} : TRUE

Spec == Init /\ [][UNCHANGED vars]_vars

\* CHOOSE binds the whole tuple element; it must not unwrap a one-element tuple.
Inv == pick = <<2>>

====

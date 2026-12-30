---- MODULE Wave37IntValue ----
EXTENDS Integers, Sequences, FiniteSets
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Spec == Init /\ [][Next]_x
Inv == {1, 2, 3} # Int
====

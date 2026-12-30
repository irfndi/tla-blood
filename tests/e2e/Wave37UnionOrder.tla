---- MODULE Wave37UnionOrder ----
EXTENDS Integers, Sequences, FiniteSets
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Spec == Init /\ [][Next]_x
Inv == UNION {Int, {1}} # {}
====

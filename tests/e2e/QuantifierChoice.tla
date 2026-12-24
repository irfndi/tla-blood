---- MODULE QuantifierChoice ----
EXTENDS Naturals
Kinds == {1, 2}

VARIABLES q

Init == q = 0

Next == \E i \in Kinds : (q' = 1) \/ (q' = 2)

Small == q \in 0..2
====

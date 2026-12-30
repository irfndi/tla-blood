---- MODULE Wave37RealCompare ----
EXTENDS Reals, Sequences
VARIABLE x
ASSUME Real = "Reals" /\ Len(Real) = 5
Init == x = 0
Next == x' = 6 / 3
====

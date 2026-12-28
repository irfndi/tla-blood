---- MODULE Wave15SymbolicCard ----
EXTENDS Integers, FiniteSets, TLC
VARIABLE x
Init == x = 0
Next == UNCHANGED x
BoundedSeq(S, n) == UNION {[1..m -> S] : m \in 0..n}
Inv ==
  /\ Cardinality([0..1 -> 1..2000]) = 4000000
  /\ Cardinality(SUBSET (1..20)) = 1048576
  /\ Cardinality(BoundedSeq(BoundedSeq({1, 2, 3}, 3), 3)) = 65641
  /\ Cardinality(BoundedSeq(BoundedSeq({1, 2}, 2), 2)) = 57
====

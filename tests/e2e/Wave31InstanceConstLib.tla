---- MODULE Wave31InstanceConstLib ----
EXTENDS Naturals, FiniteSets
Recs == [a : 1..2, b : {1, 2}]
Big == Recs \cup {[a |-> 3, b |-> 0]}
====

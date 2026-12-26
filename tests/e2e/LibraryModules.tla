---- MODULE LibraryModules ----
EXTENDS FiniteSetTheorems, Relation, NaturalsInduction, ShiViz
VARIABLE x
Init == x = 0
Next == x' = x
Spec == Init /\ [][Next]_x
====

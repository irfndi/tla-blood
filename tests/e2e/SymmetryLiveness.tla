---- MODULE SymmetryLiveness ----
EXTENDS Naturals, TLC
CONSTANT P
VARIABLE x
x0 == CHOOSE p \in P : TRUE
Init == x = x0
Next == x' \in P \ {x}
Spec == Init /\ [][Next]_x /\ WF_x(Next)
Sym == Permutations(P)
Live == <>(x # x0)
====

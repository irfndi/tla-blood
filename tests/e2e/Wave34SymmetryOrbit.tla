---- MODULE Wave34SymmetryOrbit ----
EXTENDS FiniteSets, TLC
CONSTANTS p1, p2, p3
VARIABLES marker
Procs == {p1, p2, p3}
Init == marker \in [Procs -> BOOLEAN]
Next == \E p \in Procs :
          /\ marker[p]
          /\ marker' = [marker EXCEPT ![p] = FALSE]
Sym == Permutations(Procs)
====

---- MODULE SymViewOneVar ----
EXTENDS TLC
CONSTANT P
VARIABLES a, c
Init == a \in P /\ c \in P
Next == UNCHANGED <<a, c>>
View == c
Sym == Permutations(P)
====

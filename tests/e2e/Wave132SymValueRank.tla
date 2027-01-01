---- MODULE Wave132SymValueRank ----
CONSTANT r1, r2, r3, a
P == {r1, r2, r3}
Sym == Permutations(P)
F0 == [i \in {0} |-> <<a>>]
A == [r \in P |-> IF r = r2 THEN F0 ELSE <<>>]
B == [r \in P |-> IF r = r3 THEN F0 ELSE <<>>]
VARIABLE x
Init == x = A \/ x = B
Next == UNCHANGED x
====

---- MODULE Tlab207OpArgSelectorBase ----
CONSTANT C
SOp1b(a) == {x + a : x \in {1, 2}}
SOp1c(a) == {(LET c == a * x IN x + a) : x \in {1, 2}}
OOp2(A(_, _), a, b) == A(a, b)
Def5 == [i \in 1..10 |-> i + 1][3]
====

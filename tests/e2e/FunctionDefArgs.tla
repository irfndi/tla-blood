---- MODULE FunctionDefArgs ----
EXTENDS Integers, FiniteSets
VARIABLE x
f[i \in 1..2] == i + 10
g[i, j \in 1..2] == i + j
TupleExists(S) == \E <<y>> \in S : y = 2
Init == /\ x = f[1]
        /\ f[2] = 12
        /\ g[1, 2] = 3
        /\ TupleExists({<<1>>, <<2>>})
Next == UNCHANGED x
Inv == x = 11
====

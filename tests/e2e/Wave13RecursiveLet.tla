---- MODULE Wave13RecursiveLet ----
EXTENDS Integers, FiniteSets
VARIABLES x
Step(S) == S \cup {i \in 1..3 : i \notin S /\ x[i] < Cardinality(SUBSET S)}
RECURSIVE Grow(_)
Grow(S) == LET nxt == Step(S) IN IF nxt = S THEN S ELSE Grow(nxt)
Init == x = [i \in 1..3 |-> IF i = 3 THEN 1 ELSE 0]
Next == x' = x
Inv == Grow({}) = {1,2,3}
====

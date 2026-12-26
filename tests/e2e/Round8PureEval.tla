---- MODULE Round8PureEval ----
EXTENDS Naturals, Sequences
VARIABLE x
NoTask == "none"
f == [j \in 1..2 |-> j]
g(n) == n + 1
Twice(v) == v + v
Inv == /\ NoTask = "none"
       /\ f = <<1, 2>>
       /\ g(x) = x + 1
       /\ (LET h == [k \in 1..2 |-> k] IN Len(h) = 2)
       /\ (LET twice(v) == Twice(v) IN twice(x) = x + x)
       /\ (LET G[T \in SUBSET {1, 2}] == Cardinality(T) IN G[{1}] = 1)
Init == x = 0
Next == x' = 1 - x
====

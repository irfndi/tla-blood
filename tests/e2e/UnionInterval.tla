---- MODULE UnionInterval ----
EXTENDS Naturals

VARIABLE x

Init == x = 0
Next == x' = x

Spec == Init /\ [][Next]_x

Inv == UNION {1..2048, 2..2048} = 1..2048
====

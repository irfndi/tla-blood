---- MODULE Round6QuantReuse ----
EXTENDS Naturals
VARIABLES x, y, z
Init == \E a \in {0, 1} : x = a /\ y = a /\ z = a /\ a > 0
Next == UNCHANGED <<x, y, z>>
Inv == x + y + z = 3
====

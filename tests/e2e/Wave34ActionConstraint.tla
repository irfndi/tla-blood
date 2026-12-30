---- MODULE Wave34ActionConstraint ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x' = x + 1
Bound == x <= 2
Pos == [](x >= 0)
====

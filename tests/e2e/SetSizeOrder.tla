---- MODULE SetSizeOrder ----
EXTENDS Naturals, TLC
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Inv == ToString({{2, 3}, {1, 4}, {1, 2, 3}, {4}}) = "{{4}, {1, 4}, {2, 3}, {1, 2, 3}}"
====

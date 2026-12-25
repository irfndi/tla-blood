---- MODULE ActionOpBindings ----
EXTENDS Naturals
VARIABLE x, y
A == x' \in 0..2 /\ UNCHANGED y
B == y' = y + 1
Init == x = 0 /\ y = 0
Next == [A]_x /\ [B]_y
Inv == x <= 2 /\ y <= 2
====

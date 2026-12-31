---- MODULE Wave72NestedGuards ----
EXTENDS Naturals
VARIABLES xs, ys, z
vars == <<xs, ys, z>>
Init ==
  /\ xs = {}
  /\ ys = {}
  /\ z = 0
Next ==
  /\ z < 2
  /\ \E i \in {1, 2}, j \in {3} :
       \E k \in {k0 \in 1..2 : k0 > 1} :
         /\ i < j
         /\ xs' = {10 * i + j + k}
         /\ ys' = {k}
         /\ z' = z + 1
Inv == z <= 2
Spec == Init /\ [][Next]_vars
====

---- MODULE Wave70AssignGuards ----
EXTENDS Naturals
VARIABLES xs, ys, z
vars == <<xs, ys, z>>
Init ==
  /\ xs = {}
  /\ ys = {}
  /\ z = 0
Next ==
  /\ z < 2
  /\ \E i \in 1..2, j \in 1..2 :
       /\ i < j
       /\ LET v == 10 * i + j
              w == i + j
          IN xs' = xs \cup {v} /\ ys' = ys \cup {w}
       /\ z' = z + 1
Inv == z <= 2
Spec == Init /\ [][Next]_vars
====

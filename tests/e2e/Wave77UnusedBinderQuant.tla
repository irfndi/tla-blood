---- MODULE Wave77UnusedBinderQuant ----
EXTENDS Naturals

VARIABLE x

F == [i \in 1..3 |-> i]

Init == x = 0
Next == x < 2 /\ x' = x + 1
Spec == Init /\ [][Next]_x

Inv ==
  /\ \A k \in 1..4 : [F EXCEPT ![1] = 9][1] = 9
  /\ \A k \in {} : F[1] = 99
  /\ \E k \in 1..4 : F[2] = 2
  /\ ~\E k \in 1..4 : F[2] = 9

====

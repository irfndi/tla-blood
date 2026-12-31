---- MODULE Wave78UnusedBinderMulti ----
EXTENDS Naturals

VARIABLE x

F == [i \in 1..3 |-> i]

Init == x = 0
Next == x < 2 /\ x' = x + 1
Spec == Init /\ [][Next]_x

Inv ==
  /\ \A i \in {1, 2}, k \in 1..4 : F[i] = i
  /\ \A k \in 1..4, i \in {1, 2} : F[i] = i
  /\ \E k \in 1..4, i \in {1, 2} : F[i] = 2
  /\ ~\E k \in 1..4, i \in {1, 2} : F[i] = 9
  /\ \A k \in {}, i \in {1, 2} : FALSE
  /\ ~\E k \in {}, i \in {1, 2} : TRUE

====

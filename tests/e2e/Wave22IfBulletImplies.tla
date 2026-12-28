---- MODULE Wave22IfBulletImplies ----
EXTENDS Integers
VARIABLE x
Init == x \in 0..1
Next == x' = 1 - x
Spec == Init /\ [][Next]_x
Inv ==
  /\ \A p \in {1, 2} :
     /\ IF x = 1 THEN p = 1 ELSE FALSE
     => x = 1
  /\ \A p \in {1, 2} :
     \/ x = 2
     \/ IF x = 1 THEN p = 2 ELSE FALSE
     => p = 2
====

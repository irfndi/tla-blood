---- MODULE Wave118ActionExistsUnderAnd ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next ==
  \/ /\ x < 2
     /\ \E i \in 1..2, j \in {0}:
          /\ x' = i + j
          /\ x > -100
  \/ /\ x = 2
     /\ UNCHANGED x
Inv == x \in 0..2
====

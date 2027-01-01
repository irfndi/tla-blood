---- MODULE Wave116NestedAction ----
EXTENDS Naturals
VARIABLES x, y
vars == <<x, y>>
Init ==
  /\ x = 0
  /\ y = 0
Next ==
  /\ x < 2
  /\ \E a \in 1..2 :
       \E b \in 1..a :
         \E c \in {b} :
           /\ x' = x + 1
           /\ y' = y + c
Inv == x <= 2 /\ y <= 4
Spec == Init /\ [][Next]_vars
====

---- MODULE Wave120SimpleInit ----
EXTENDS Naturals
VARIABLES x, y
Init ==
  /\ x \in 1..3
  /\ y \in 1..2
Next == UNCHANGED <<x, y>>
Inv == x \in 1..3 /\ y \in 1..2
Spec == Init /\ [][Next]_<<x, y>>
====

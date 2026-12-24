---- MODULE ModuleInstanceScoping ----
EXTENDS Naturals
VARIABLE value
  ---------- MODULE Ring ----------
  VARIABLE cardinality
  RingMembers == 0 .. (cardinality - 1)
  Init == /\ cardinality > 1
          /\ value \in RingMembers
  Next == value' = (value + 1) % cardinality
  TypeOK == value \in RingMembers
  Spec == Init /\ [][Next]_<<value, cardinality>>
  =================================
Z7(cardinality) == INSTANCE Ring
Init == Z7(3)!Init
Next == Z7(3)!Next
Spec == Init /\ [][Next]_value
TypeOK == value \in 0 .. 2
====

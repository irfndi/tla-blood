---- MODULE NestedInstanceParam ----
EXTENDS Naturals
VARIABLE value
  ---------- MODULE Ring ----------
  VARIABLE cardinality
  RingMembers == (0 .. (cardinality - 1))
  Init == /\ cardinality > 1 /\ value \in RingMembers
  Increment == value' = (value + 1) % cardinality
  Next == Increment
  Spec == Init /\ [][Next]_<<value, cardinality>>
  =================================
Z7(cardinality) == INSTANCE Ring
SpecA == Z7(7)!Spec
====

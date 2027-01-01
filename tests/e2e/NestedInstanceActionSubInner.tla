---- MODULE NestedInstanceActionSubInner ----
EXTENDS Integers
CONSTANT C
VARIABLE x
vars == <<x>>
Init == x = C
Next == x < C /\ x' = x + 1
Spec == Init /\ [][Next]_vars
====

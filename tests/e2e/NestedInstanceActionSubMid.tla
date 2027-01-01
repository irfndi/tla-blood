---- MODULE NestedInstanceActionSubMid ----
EXTENDS Integers
CONSTANT C
VARIABLES x, y
vars == <<x, y>>
M == INSTANCE NestedInstanceActionSubInner WITH C <- C, x <- x
Init == x = C /\ y = 0
Next == x' = (IF x < C THEN x + 1 ELSE x) /\ y' = 1 - y
Spec == Init /\ [][Next]_vars
Refinement == M!Spec
====

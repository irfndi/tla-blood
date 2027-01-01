---- MODULE NestedInstancePrimeMid ----
EXTENDS Integers
CONSTANT C
VARIABLE x
M == INSTANCE NestedInstancePrimeInner WITH C <- C, x <- x - 1
Init == x = C + 1
Next == x < C + 2 /\ x' = x + 1
Spec == Init /\ [][Next]_x
Refinement == M!Spec
====

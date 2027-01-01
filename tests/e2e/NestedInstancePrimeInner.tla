---- MODULE NestedInstancePrimeInner ----
EXTENDS Integers
CONSTANT C
VARIABLE x
Init == x = C
Next == x < C + 1 /\ x' = x + 1
Spec == Init /\ [][Next]_x
====

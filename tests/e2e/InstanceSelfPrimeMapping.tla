---- MODULE InstanceSelfPrimeMapping ----
EXTENDS Integers
VARIABLE x
M == INSTANCE InstanceSelfPrimeInner WITH x <- x + 1
Init == x = 0
Next == x < 2 /\ x' = x + 1
Spec == Init /\ [][Next]_x
Refinement == M!Spec
====

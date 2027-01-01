---- MODULE InstanceSelfPrimeInner ----
EXTENDS Integers
VARIABLE x
Init == x = 1
Next == x < 3 /\ x' = x + 1
Spec == Init /\ [][Next]_x
====

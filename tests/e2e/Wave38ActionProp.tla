---- MODULE Wave38ActionProp ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == \/ x < 3 /\ x' = x + 1
        \/ x = 3 /\ x' = x
Spec == Init /\ [][Next]_x
Prop == x' >= 0
====

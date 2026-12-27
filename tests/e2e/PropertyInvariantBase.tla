---- MODULE PropertyInvariantBase ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == \/ x = 0 /\ x' = 1
        \/ x = 0 /\ x' = 2
Inv == x /= 2
Spec == Init /\ [][Next]_x
Prop == <>(x = 1)
====

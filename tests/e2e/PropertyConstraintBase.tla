---- MODULE PropertyConstraintBase ----
EXTENDS Naturals

VARIABLE x

Init == x = 0
Next == x' = x + 1
Bound == x < 3
Inv == TRUE
Prop == [](x >= 0)
Spec == Init /\ [][Next]_x
====

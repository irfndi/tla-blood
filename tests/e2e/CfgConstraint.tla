---- MODULE CfgConstraint ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x' = x + 1
Spec == Init /\ [][Next]_x
Inv == TRUE
Con == x < 3
Post == TRUE
PostBad == FALSE
====

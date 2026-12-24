---- MODULE CfgView ----
EXTENDS Naturals
VARIABLES x, y
Init == x = 0 /\ y = 0
Next == x < 3 /\ x' = x + 1 /\ y' = y + 1
Spec == Init /\ [][Next]_<<x, y>>
Inv == x <= 3
View == x % 2
====

---- MODULE RecursionGuard ----
VARIABLE x
A == A
Init == x = 0 /\ A
Next == UNCHANGED x
Inv == TRUE
====

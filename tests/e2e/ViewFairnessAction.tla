---- MODULE ViewFairnessAction ----
EXTENDS Integers
VARIABLES x, y
vars == <<x, y>>
A == (x' = x /\ y' = y) \/ (x = 0 /\ x' = 2 /\ y' = 0)
B == (x' = x /\ y' = y) \/ (x = 0 /\ x' = 1 /\ y' = 1)
Next == A \/ B
Init == x = 0 /\ y = 0
Spec == Init /\ [][Next]_vars /\ WF_vars(A) /\ SF_vars(B)
V == 0
Prop == ~[](x = 0)
====

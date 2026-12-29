---- MODULE Wave25DeadlockInvariant ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == (x = 0 /\ x' = 1) \/ (x = 0 /\ x' = 5)
Inv == x # 5
====

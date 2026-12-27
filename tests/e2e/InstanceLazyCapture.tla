---- MODULE InstanceLazyCapture ----
EXTENDS Naturals, TLC
VARIABLES log, x, f
M == INSTANCE LazyInstanceMod
Init == log = 1 /\ x = 0 /\ f = [k \in {1} |-> (CHOOSE r \in {M!Read} : TRUE)]
Next == /\ x < 1
        /\ x' = x + 1
        /\ UNCHANGED <<log, f>>
Inv == f[1] = 1
====

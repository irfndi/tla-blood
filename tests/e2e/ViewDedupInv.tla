---- MODULE ViewDedupInv ----
EXTENDS Naturals
VARIABLE v, h
Init == v = 0 /\ h = 0
Next == v = 0 /\ h = 0 /\ v' = 0 /\ h' = 1
View == v
Inv == h = 0
====

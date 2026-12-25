---- MODULE PrimeNestedOp ----
EXTENDS Naturals
VARIABLE x, y
a \prec b == <<a, b>> \in y
P == ~(1 \prec 1)
Init == x = 0 /\ y = {}
Next == /\ x' = 1
        /\ y' = {<<1, 1>>}
        /\ P'
Inv == x = 0
====

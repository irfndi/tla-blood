---- MODULE Wave23TupleBinderFunc ----
EXTENDS Naturals
VARIABLE n, f
Init == n = 0 /\ f = [k \in {1, 2} |-> 0]
Next == /\ n < 2
        /\ n' = n + 1
        /\ f' = IF n = 0 THEN f ELSE [k \in {1, 2} |-> CHOOSE v \in {0, 1} : \E <<x, y>> \in {f} : x = v]
====

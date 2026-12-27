---- MODULE ExceptNonIntKey ----
EXTENDS Naturals
CONSTANT M
VARIABLES n, f
Init == n = 0 /\ f = [k \in 1..2 |-> 0]
Next == /\ n < 2
        /\ n' = n + 1
        /\ f' = IF n = 0 THEN [f EXCEPT ![1] = 1] ELSE [f EXCEPT ![M] = 2]
====

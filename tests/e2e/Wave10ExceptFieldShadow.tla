---- MODULE Wave10ExceptFieldShadow ----
EXTENDS Naturals
VARIABLE n, r, b
Init == /\ n = 0
        /\ r = [x \in {"a", "b"} |-> 0]
        /\ b = 0
Next == /\ n < 3
        /\ n' = n + 1
        /\ r' = [r EXCEPT !.a = n]
        /\ b' = 0
Inv == r.a = IF n = 0 THEN 0 ELSE n - 1
====

---- MODULE Wave52ValueExcept ----
EXTENDS Naturals
VARIABLES f, x
Init == f = [i \in {1, 2, 3} |-> [a |-> i, b |-> 0]] /\ x = 0
Next == /\ x < 1
        /\ x' = x + 1
        /\ f' = [i \in {1, 2, 3} |-> IF i = 2 THEN [f[i] EXCEPT !.b = @ + 1] ELSE f[i]]
Inv == x <= 1
====

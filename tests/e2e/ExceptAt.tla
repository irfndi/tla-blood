---- MODULE ExceptAt ----
EXTENDS Naturals

VARIABLES f

Init == f = [i \in 1..2 |-> 0]

Step(i) == /\ f[i] < 2
           /\ f' = [f EXCEPT ![i] = @ + 1]

Next == \E i \in 1..2 : Step(i)

Spec == Init /\ [][Next]_f

Inv == \A i \in 1..2 : f[i] <= 2
====

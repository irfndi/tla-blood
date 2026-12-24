---- MODULE CaseExpr ----
EXTENDS Naturals

VARIABLES n

Init == n = 0

Next == /\ n < 3
        /\ n' = CASE n = 0 -> 1
                     [] n = 1 -> 2
                     [] OTHER -> 3
        /\ TRUE

Spec == Init /\ [][Next]_n

Inv == n \in 0..3
Overflow == n < 3
====

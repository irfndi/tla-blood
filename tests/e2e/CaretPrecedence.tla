---- MODULE CaretPrecedence ----
EXTENDS Naturals

VARIABLE x

Init == x = 0
Next == x' = x

Inv == /\ 2 * 2 ^ 3 = 16
       /\ 2 ^ 3 ^ 2 = 512
       /\ 2 * 2 ^ 3 + 1 = 17
====

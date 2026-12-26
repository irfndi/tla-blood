---- MODULE Round6LocalLetState ----
EXTENDS Naturals
VARIABLES x, y
Init == x = 0 /\ y = 0
Op(i, j) == \/ x < 3 /\ x' = x + i /\ y' = j
            \/ x = 3 /\ x' = 0 /\ y' = j
A == LET L(i) == Op(i, 1)
         M == Op(0, 2)
     IN L(1) \/ M
Next == LET M == Op(0, 1) IN M \/ A
Inv == x <= 3 /\ y <= 2
====

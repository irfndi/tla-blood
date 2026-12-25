---- MODULE RangeInvariantOps ----
EXTENDS Naturals
VARIABLES x, y
MaxOf(a, b) == IF a >= b THEN a ELSE b
MaxOf(a) == a + 1
Init == x = 0 /\ y = 0
Next == x < 2 /\ x' = x + 1 /\ y' = MaxOf(x', x') + 1
Inv == x \in 0..2 /\ y \in 0..MaxOf(3) /\ y >= 0
====

---- MODULE Wave131InvariantBeforeInitError ----
EXTENDS Naturals
VARIABLES x, y
Init == x \in 1..3 /\ y = 1 \div (2 - x)
Next == UNCHANGED <<x, y>>
Inv == x > 5
====

---- MODULE Wave43DenseEnv ----
EXTENDS Integers
VARIABLES a, b, c

Init == /\ a = 0
        /\ b \in {1, 2}
        /\ c = 0

Next == /\ a' = IF a < 2 THEN a + 1 ELSE a
        /\ b' = b
        /\ c' = IF a = 1 THEN {x \in 1..3 : x > b} ELSE c

Lazy == {y \in 0..a : y < b}

Inv == /\ a >= 0
       /\ \A y \in Lazy : y <= 2
====

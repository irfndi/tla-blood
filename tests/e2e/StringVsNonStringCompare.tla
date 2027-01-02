---- MODULE StringVsNonStringCompare ----
EXTENDS Integers, FiniteSets
VARIABLE x
Fill(c, D) == [d \in D |-> IF d \in DOMAIN c THEN c[d] ELSE 0]
ASSUME Fill([p |-> 1], {1, 2, "p"}) = [p |-> 1]
Init == x = 0
Next == x' = 1
====

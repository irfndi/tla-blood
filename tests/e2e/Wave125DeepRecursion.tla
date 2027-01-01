---- MODULE Wave125DeepRecursion ----
EXTENDS Integers
VARIABLE x
RECURSIVE F(_)
F(n) == IF n = 0 THEN 0 ELSE 1 + F(n - 1)
Init == x = 0
Next == x' = x
Inv == F(2000) = 2000
====

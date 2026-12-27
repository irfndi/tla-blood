---- MODULE DeepRecursion ----
EXTENDS Naturals
CONSTANT Depth
RECURSIVE Count(_)
Count(n) == IF n = 0 THEN 0 ELSE 1 + Count(n - 1)
VARIABLE total
Init == total = 0
Next == total' = Count(Depth)
====

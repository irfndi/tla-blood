---- MODULE ConstraintInvariantOutside ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x' = x + 1
Safe == x # 2
Limit == x < 2
====

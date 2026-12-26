---- MODULE SimActionConstraint ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x' = x + 1
StepBound == x' <= 2
StateBound == x <= 2
Inv == x <= 100
====

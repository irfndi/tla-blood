---- MODULE HashCollisionDedupe ----
EXTENDS Naturals
VARIABLES x
Init == x = {1, 4} \/ x = {2, 3}
Next == x' = x
====

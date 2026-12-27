---- MODULE HashCollisionDedupe ----
EXTENDS Naturals
VARIABLES x
Init == x = {1, 2} \/ x = {3, 961290360}
Next == x' = x
====

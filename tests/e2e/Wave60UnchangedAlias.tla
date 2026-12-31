---- MODULE Wave60UnchangedAlias ----
EXTENDS Integers
VARIABLES x, y
vars == <<x, y>>
Init == x = 0 /\ y = 0
Next == x < 2 /\ x' = x + 1 /\ y' = y \/ x = 2 /\ UNCHANGED vars
Inv == x <= 2
====

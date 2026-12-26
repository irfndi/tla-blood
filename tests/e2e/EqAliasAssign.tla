---- MODULE EqAliasAssign ----
EXTENDS Integers
VARIABLES x, y
Alias == x
Init == Alias = 0 /\ y = 0
Next == \/ (Alias)' = (x + 1) % 2 /\ y' = (y + 1) % 2
        \/ (LET current == y IN current' = 0 /\ UNCHANGED x)
Inv == x < 2 /\ y < 2
====

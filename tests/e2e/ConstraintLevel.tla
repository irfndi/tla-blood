---- MODULE ConstraintLevel ----
EXTENDS Naturals, TLC
VARIABLE x
Init == x = 0
Next == x' = x + 1
Limit == TLCGet("level") < 3
Safe == TLCGet("level") < 3
====

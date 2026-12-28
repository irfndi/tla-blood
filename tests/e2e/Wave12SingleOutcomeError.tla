---- MODULE Wave12SingleOutcomeError ----
EXTENDS Naturals
VARIABLES x
Init == x = 0
Next == x' = 1
Inv == (x = 1) \/ 5
====

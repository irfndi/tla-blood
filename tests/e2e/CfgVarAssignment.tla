---- MODULE CfgVarAssignment ----
\* A cfg CONSTANT assignment that names a VARIABLE or an undeclared name is
\* ignored, matching TLC's SpecProcessor (it only assigns root-module tables).
EXTENDS Naturals
CONSTANT N
VARIABLE x
Init == x = N
Next == x' = x
Inv == x = 1 /\ N = 1
====

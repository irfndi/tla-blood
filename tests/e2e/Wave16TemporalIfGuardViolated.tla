---- MODULE Wave16TemporalIfGuardViolated ----
EXTENDS Naturals
VARIABLE x
RECURSIVE never(_)
never(n) == IF n = 0 THEN []<>(x = 2) ELSE never(n - 1)
Spec == x = 0 /\ [][x' = (x + 1) % 3]_x
ViolatedProp == never(2)
====

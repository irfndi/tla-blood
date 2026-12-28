---- MODULE Wave16TemporalIfGuard ----
EXTENDS Naturals
VARIABLE x
RECURSIVE ap(_)
ap(n) == IF n = 0 THEN <>(x = 0) ELSE ap(n - 1)
RECURSIVE rev(_)
rev(n) == IF n > 0 THEN rev(n - 1) ELSE <>(x = 0)
Spec == x = 0 /\ [][x' = (x + 1) % 3]_x
OkProp == ap(3) /\ rev(3)
====

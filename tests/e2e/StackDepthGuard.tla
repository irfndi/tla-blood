---- MODULE StackDepthGuard ----
EXTENDS Naturals

VARIABLE x

R(n) == IF n = 0 THEN 0 ELSE 1 + R(n - 1)
V == R(400) = 1

Init == x = 0
Next == x' = x
====

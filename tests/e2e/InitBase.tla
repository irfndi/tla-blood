---- MODULE InitBase ----
EXTENDS Naturals
VARIABLE n

Init == n = 0
Next == n' = IF n < 2 THEN n + 1 ELSE 0
Inv == n <= 2
====

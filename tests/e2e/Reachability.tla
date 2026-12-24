---- MODULE Reachability ----
EXTENDS Naturals
VARIABLES n
Init == n = 0
Next == n < 2 /\ n' = n + 1
====

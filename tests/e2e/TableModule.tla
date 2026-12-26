---- MODULE TableModule ----
EXTENDS Naturals
CONSTANT Limit
VARIABLE count
Step == count < Limit /\ count' = count + 1
Table[n \in 0..Limit] == IF n = 0 THEN 1 ELSE Table[n - 1] + 1
====

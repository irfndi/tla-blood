---- MODULE ExtendsClosure ----
EXTENDS Naturals, Integers, Sequences, FiniteSets, Bags, TLC, Graphs, Functions, RealTime
VARIABLE x
Init == x = 0
Next == x' = IF x = 0 THEN 1 ELSE 0
Inv == x >= 0 /\ x <= 1
====

---- MODULE EnumerationLimit ----
EXTENDS Naturals

VARIABLE x

Big == \E i \in 1 .. 2000000 : i = 1

Init == x = 0
Next == x' = x
Inv == (1 .. 2000000) = {}
====

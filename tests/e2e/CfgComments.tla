---- MODULE CfgComments ----
EXTENDS Naturals
CONSTANT N
VARIABLE x
Init == x = 0 /\ N = 2
Next == x' = (x + 1) % N
Inv == x <= N
====

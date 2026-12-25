---- MODULE ActionConstraint ----
EXTENDS Integers

VARIABLE x

Init == x = 0

Next == x' = x + 1

Act == x' < 3
====

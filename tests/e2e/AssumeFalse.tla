---- MODULE AssumeFalse ----
EXTENDS Integers

ASSUME 1 + 1 = 3

VARIABLE x

Init == x = 0

Next == x' = x + 1
====

---- MODULE AssumeEvalError ----
EXTENDS Integers

ASSUME MissingValue = 1

VARIABLE x

Init == x = 0

Next == x' = x + 1
====

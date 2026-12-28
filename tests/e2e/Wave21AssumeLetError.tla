---- MODULE Wave21AssumeLetError ----
EXTENDS Integers
ASSUME \A i \in 1..2 : LET r == [a |-> 1] IN r.missing = 0
VARIABLE x
Init == x = 0
Next == UNCHANGED x
====

---- MODULE Wave21AssumeError ----
EXTENDS Integers
ASSUME \A n \in 0..3 : (CHOOSE m \in 0..n : m > n) > 0
VARIABLE x
Init == x = 0
Next == UNCHANGED x
====

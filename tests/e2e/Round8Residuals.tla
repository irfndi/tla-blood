---- MODULE Round8Residuals ----
EXTENDS Integers, Sequences, DyadicRationals
VARIABLE x
ASSUME -7 \div 2 = -3
ASSUME -7 % 2 = 1
ASSUME - (3 - 5) = 2
ASSUME NamedFact == 3
ASSUME Half([num |-> 2, den |-> -1]) = [num |-> 1, den |-> -1]
ASSUME Reduce([num |-> 4, den |-> 6]) = [num |-> 2, den |-> 3]
Init == x = 0
Next == x' = x
Inv == x = 0 /\ NamedFact = 3
====

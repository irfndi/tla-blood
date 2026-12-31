---- MODULE OnTheFlyLiveness ----
EXTENDS Naturals
VARIABLE x
Slow == \A i \in 1..10000: x + i >= 0
Init == x = 0
Next == /\ Slow /\ IF x < 1000 THEN x' = x + 1 ELSE x' = x
Violated == []<>(x = 0)
Satisfied == []<>(x >= 0)
====

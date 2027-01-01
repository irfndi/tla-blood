---- MODULE NotPrecedence ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == x < 2 /\ x' = x + 1
Spec == Init /\ [][Next]_x
NotEq == ~ x = 2
NotAnd == ~ x = 2 /\ x >= 0
NotIn == ~ x \in {2, 3}
====

---- MODULE Cartesian ----
EXTENDS Naturals

A == {0, 1}
B == {0, 1, 2}
Pairs == A \X B

VARIABLES a, b

Init == a = 0 /\ b = 0

Next == (/\ a < 1 /\ a' = a + 1 /\ UNCHANGED b)
     \/ (/\ a = 1 /\ a' = 0 /\ b' = (IF b < 2 THEN b + 1 ELSE 0))

Spec == Init /\ [][Next]_<<a, b>>

Inv == <<a, b>> \in Pairs
====

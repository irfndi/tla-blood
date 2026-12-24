---- MODULE ActionSubscripts ----
EXTENDS Naturals
VARIABLES x, y
A == x + y < 3 /\ x' = x + 1 /\ y' = y
B == x + y < 3 /\ x' = x /\ y' = y + 1
Next == \E i \in 1..2 : IF i = 1 THEN A ELSE B
Init == x = 0 /\ y = 0
Spec == Init /\ [][Next]_<<x, y>>
Sym == [][Next]_<<x, <<y>>>>
Empty == [][x' = x]_<<>>
Inv == x + y <= 3
====

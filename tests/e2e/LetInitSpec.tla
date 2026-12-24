---- MODULE LetInitSpec ----
EXTENDS Naturals
VARIABLES x, y
Init == \E k \in {1, 2} : LET v == k * 10 IN /\ x = v /\ y = 0
Next == /\ y < 3 /\ x' = x /\ y' = y + 1
Inv == x \in {10, 20} /\ y <= 3
InvFail == y < 2
Spec == Init /\ [][Next]_<<x, y>>
====

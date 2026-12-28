---- MODULE Wave17PossibleUnwitnessed ----
EXTENDS Naturals, TLC

VARIABLE x

Init == x = 0

Next == x' = (x + 1) % 3

AtOne == x = 1

Unreachable == x = 5

BigJump == x' = x + 2

Spec == Init /\ [][Next]_x

====

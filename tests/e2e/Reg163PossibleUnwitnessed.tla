---- MODULE Reg163PossibleUnwitnessed ----
EXTENDS Naturals, TLC
VARIABLE x
Init == x = 0
Next == x' = (x + 1) % 3
Seen == x = 1
Never == x = 5
====

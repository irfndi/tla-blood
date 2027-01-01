---- MODULE Wave126ShiftR ----
EXTENDS Integers, Bitwise
VARIABLE x
Init == x = shiftR(-1, 29)
Next == UNCHANGED x
Inv == x = 7
====

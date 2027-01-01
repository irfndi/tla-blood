---- MODULE Wave125PowOverflow ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == x' = x + 1
Inv == 2^31 > 0
====

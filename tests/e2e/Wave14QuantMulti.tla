---- MODULE Wave14QuantMulti ----
EXTENDS Naturals
VARIABLES x, p
Init == x = 0 /\ p = 0
Next ==
  /\ x < 2
  /\ p < 12
  /\ \E a \in 1..2, b \in 1..2, c \in 1..2, d \in 1..2 :
        /\ p' = (a - 1) * 8 + (b - 1) * 4 + (c - 1) * 2 + (d - 1)
        /\ x' = x + 1
Inv ==
  /\ \A a \in 1..2, b \in 1..2, c \in 1..2, d \in 1..2 :
        (a + b + c + d) >= 4 /\ (a + b + c + d) <= 8
  /\ p <= 15
====

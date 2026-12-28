---- MODULE Wave16OperatorArgPrime ----
EXTENDS Naturals, Sequences
VARIABLES q, n
MapSeq(s, Op(_)) == [i \in DOMAIN s |-> Op(s[i])]
NextInc(x) == x + n'
Pushed == MapSeq(q, NextInc)
Init == q = <<1, 2>> /\ n = 0
Next == /\ n < 3 /\ n' = n + 1 /\ q' = IF Pushed = Pushed THEN Append(q, n) ELSE q
Inv == n <= 3
====

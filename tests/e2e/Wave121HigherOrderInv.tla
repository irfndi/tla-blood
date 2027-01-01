---- MODULE Wave121HigherOrderInv ----
EXTENDS Naturals, Sequences
VARIABLES q, n
MapSeq(s, Op(_)) == [i \in DOMAIN s |-> Op(s[i])]
Doubled == MapSeq(q, LAMBDA x : 2 * x)
Init == /\ q = <<1, 2>>
        /\ n = 0
Next == /\ n < 2
        /\ n' = n + 1
        /\ q' = q
Inv == Len(Doubled) = Len(q)
====

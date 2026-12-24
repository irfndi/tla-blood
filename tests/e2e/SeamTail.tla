---- MODULE SeamTail ----
EXTENDS Naturals, Sequences
VARIABLE x
Ignore(v) == TRUE
Dom(f, i) == i \in DOMAIN f
Fn == [i \in {1, 2} |-> i * i]
Init == x = 0
Step == /\ x < 3
        /\ Ignore(<<>>[1])
        /\ Ignore(x + 1 = "bad")
        /\ Ignore(1 \div 0 = 0)
        /\ Dom(Fn, 1)
        /\ x' = x + 1
Next == Step \/ (x = 3 /\ x' = 3)
Spec == Init /\ [][Next]_x
Inv == x <= 3
====

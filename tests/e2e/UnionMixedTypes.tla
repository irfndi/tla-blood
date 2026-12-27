---- MODULE UnionMixedTypes ----
EXTENDS Naturals, TLC
VARIABLE s, f, g
Init == /\ s = (Int \union {"a"})
        /\ f = [i \in {1, 2} |-> i + 1]
        /\ g = [i \in {1, 2} |-> 1 + i]
Next == UNCHANGED <<s, f, g>>
Inv == /\ "a" \in s
       /\ 0 \in s
       /\ "z" \in (STRING \union {"a"})
       /\ f = g
====

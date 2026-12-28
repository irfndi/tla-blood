---- MODULE Wave8StateScan ----
EXTENDS Naturals
VARIABLE x, s, r
Init ==
  /\ x = 0
  /\ s = [i \in 1..3 |-> i * 10]
  /\ r = [a |-> {0, 1, 2}, b |-> <<3, 4>>]
Next ==
  /\ x < 3
  /\ x' = x + 1
  /\ s' = [i \in 1..3 |-> i * 10 + x']
  /\ r' = [r EXCEPT !.a = r.a \cup {x'}]
Inv ==
  /\ s[1] = 10 + x
  /\ x \in r.a
====

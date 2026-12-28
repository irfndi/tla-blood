---- MODULE Wave9QuantifierFast ----
EXTENDS Naturals, FiniteSets
VARIABLE x, s, f, r
Tag(v) == IF v \in {"a", "b"} THEN 1 ELSE 2
Init ==
  /\ x = 0
  /\ s = {}
  /\ f = [i \in 1..2 |-> {i}]
  /\ r = "a"
Next ==
  /\ x < 3
  /\ x' = x + 1
  /\ s' = { y \in 1..3 : y <= x' /\ Tag("a") = 1 }
  /\ f' = [i \in 1..2 |-> f[i] \cup {x'}]
  /\ r' = IF (r = "a" /\ \E u \in 1..3, v \in 1..3 : u + v = 4) THEN "b" ELSE "a"
Inv ==
  /\ \A i \in 1..2 : \E u \in f[i] : u >= 1
  /\ \A y \in s : y \in {1, 2, 3}
  /\ r \in {"a", "b"}
  /\ Tag("b") = 1
  /\ \A i \in 1..2, j \in 1..2 : i + j <= 4
====

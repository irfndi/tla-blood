---- MODULE Wave48Enumeration ----
EXTENDS Naturals, FiniteSets
VARIABLES s, n
S == 1..4
Init == s = {} /\ n = 0
Step ==
  /\ s' \in SUBSET(S)
  /\ \A x \in s' : x <= 3
  /\ n' = n + 1
  /\ n < 2
Order ==
  /\ s' \in SUBSET(1..4)
  /\ s' = {3}
  /\ UNCHANGED n
Next == \/ Step
        \/ (n = 2 /\ Order)
PairSet == {<<a, b>> : a \in 1..6, b \in 1..6}
QAll == \A a, b \in 1..6 : <<a, b>> \in PairSet
TypeOK ==
  /\ s \in SUBSET(S)
  /\ n \in 0..2
  /\ Cardinality(PairSet) = 36
  /\ QAll
  /\ Cardinality({x \in 1..8 : x % 2 = 0}) = 4
====

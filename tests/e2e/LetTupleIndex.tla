---- MODULE LetTupleIndex ----
EXTENDS Integers, Sequences
VARIABLE s
Init == s = 0
Next == UNCHANGED s
Spec == Init /\ [][Next]_s
Inv ==
  LET e == <<TRUE, "a", 2>>
  IN /\ e[1]
     /\ e[2] = "a"
     /\ e[3] = 2
====

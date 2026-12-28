---- MODULE Wave20IntervalSets ----
EXTENDS Integers, Sequences
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Spec == Init /\ [][Next]_x
Probe ==
  /\ FoldSet(LAMBDA a, b : a + b, 0, 0 .. 10000) = 50005000
  /\ FoldFunctionOnSet(LAMBDA a, b : {a} \cup b, {}, [n \in 1 .. 9999 |-> n], 2 .. 9998) = 2 .. 9998
  /\ (0 .. 2000) = {i \in 0 .. 2000 : TRUE}
  /\ {0 : i \in -900000 .. 0} = {0}
  /\ \E i \in 0 .. 1000000 : i > 999999
====

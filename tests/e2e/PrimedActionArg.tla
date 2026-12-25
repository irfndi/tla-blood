---- MODULE PrimedActionArg ----
VARIABLE x
Init == x = 0
Fcn(P) == [i \in {1} |-> P]
Next == Fcn(x' = 1)[1]
Inv == x = 0
====

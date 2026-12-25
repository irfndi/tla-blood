---- MODULE SetFilterDomain ----
EXTENDS Integers, FiniteSets
F == {[i \in {1} |-> 1], [i \in {2} |-> 2]}
VARIABLE x
Init == x = 0 /\ {f \in F : f[2] = 2} = {[i \in {2} |-> 2]}
Next == UNCHANGED x
Inv == x = 0
====

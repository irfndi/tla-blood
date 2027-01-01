---- MODULE Wave121ParamInitQuant ----
EXTENDS Integers
VARIABLE s
Init(var) == \E val \in 0..3: var = 1
Spec == Init(s) /\ [][UNCHANGED s]_s
====

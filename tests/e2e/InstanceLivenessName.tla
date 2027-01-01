---- MODULE InstanceLivenessName ----
EXTENDS Naturals
VARIABLES x, marked
vars == <<x, marked>>
Init == x = 0 /\ marked = {}
Step == x = 0 /\ x' = 1 /\ marked' = {1}
Next == Step
Spec == Init /\ [][Next]_vars
R == INSTANCE InstanceLivenessNameInner WITH Target <- {1}
Refines == R!Spec
====

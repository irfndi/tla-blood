---- MODULE InstanceLivenessNameInner ----
EXTENDS Naturals
CONSTANT Target
VARIABLE marked
vars == <<marked>>
Init == marked = {}
Next == marked' = Target
Spec == Init /\ [][Next]_vars /\ WF_vars(Next)
====

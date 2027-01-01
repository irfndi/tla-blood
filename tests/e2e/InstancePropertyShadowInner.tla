---- MODULE InstancePropertyShadowInner ----
CONSTANT A
VARIABLES votes, maxBal
Init == votes = [a \in A |-> {}] /\ maxBal = 0
Step(a) == \A a \in A : a = a /\ maxBal' = 1 /\ UNCHANGED votes
Next == \E a \in A : Step(a)
Spec == Init /\ [][Next]_<<votes, maxBal>>
====

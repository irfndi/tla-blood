---- MODULE InstancePropertyShadow ----
CONSTANT A
VARIABLES maxBal, msgs
votes == [a \in A |-> {m \in msgs : m = a}]
V == INSTANCE InstancePropertyShadowInner
Init == maxBal = 0 /\ msgs = {}
Next == \/ /\ maxBal' = 1 /\ msgs' = msgs
        \/ /\ msgs' = msgs \cup {3} /\ maxBal' = maxBal
Spec == Init /\ [][Next]_<<maxBal, msgs>>
SimpleProperty == V!Spec
====

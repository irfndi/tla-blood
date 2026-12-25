---- MODULE Gh1134SingleUser ----
EXTENDS Gh1134Base

ASSUME Cardinality(UserIDs) = 1

Init == StateMachine!Init(UserIDs)
Next == \E user \in UserIDs : StateMachine!Next(user)
Spec == Init /\ [][Next]_State
====

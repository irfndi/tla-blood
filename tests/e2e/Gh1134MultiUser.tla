---- MODULE Gh1134MultiUser ----
EXTENDS Gh1134Base

SingleUserP(n) == INSTANCE Gh1134SingleUser WITH
    UserIDs <- {n},
    State <- n :> State[n]

Init == StateMachine!Init(UserIDs)
Next == \E user \in UserIDs : StateMachine!Next(user)
Spec == Init /\ [][Next]_State
====

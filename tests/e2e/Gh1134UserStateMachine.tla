---- MODULE Gh1134UserStateMachine ----
EXTENDS Sequences

VARIABLE State

Init(userIDs) ==
    State = [u \in userIDs |-> "INIT"]

Next(user) ==
    State' = [State EXCEPT ![user] = "DONE"]
====

---- MODULE TemporalRefineAbs ----
VARIABLES apc, ac
vars == <<apc, ac>>
Threads == 1..2
Init == apc = [t \in Threads |-> "start"] /\ ac = 0
Next == \E t \in Threads : apc[t] = "start" /\ apc' = [apc EXCEPT ![t] = "done"] /\ ac' = ac + 1
Spec == Init /\ [][Next]_vars
====

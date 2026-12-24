---- MODULE LivenessFair ----
EXTENDS Naturals
VARIABLE x
Inc == x < 2 /\ x' = x + 1
Stutter == x' = x
Next == Inc \/ Stutter
WeakSpec == x = 0 /\ [][Next]_x /\ WF_x(Inc)
StrongSpec == x = 0 /\ [][Next]_x /\ SF_x(Inc)
UnfairSpec == x = 0 /\ [][Next]_x
Live == <>(x = 2)
Terminates == []<>(x = 2)
====

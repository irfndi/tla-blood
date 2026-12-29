---- MODULE Wave25DeadlockLivenessProps ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x < 2 /\ x' = x + 1
Spec == Init /\ [][Next]_x
FalseLiveness == (\A i \in 0..1 : []<>(x = i)) ~> (x = 2)
Tautology == (x = x) ~> (x = x)
====

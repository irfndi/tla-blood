---- MODULE AssumeTemporal ----
EXTENDS Naturals

ASSUME N > 0

CONSTANT N

VARIABLES n

vars == <<n>>

Init == n = 0

Next == n < N /\ n' = n + 1

Spec == Init /\ [][Next]_vars /\ WF_vars(Next)

ElsePrecedence == (IF n = 0 THEN TRUE ELSE TRUE /\ n = 1) = (n <= 1)

Inv == /\ n <= N
       /\ ElsePrecedence
Liveness == (n = 0) ~> (n = N)
AlwaysSafe == []Inv
EventuallyTop == <>(n = N)
StrongFairness == SF_vars(Next)
====

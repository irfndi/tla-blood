---- MODULE CfgConstants ----
EXTENDS Naturals

CONSTANTS N, Step

VARIABLES x

Init == x = 0

Next == /\ x + Step <= N
        /\ x' = x + Step

Spec == Init /\ [][Next]_x

TypeOK == x >= 0 /\ x <= N
BelowN == x < N
====

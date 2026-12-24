---- MODULE CfgModelValues ----
EXTENDS Naturals
CONSTANT Actors
VARIABLE n
Init == n = 0
Next == /\ n < Cardinality(Actors)
        /\ n' = n + 1
Spec == Init /\ [][Next]_n
TypeOK == n <= Cardinality(Actors)

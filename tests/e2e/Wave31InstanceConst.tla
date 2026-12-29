---- MODULE Wave31InstanceConst ----
EXTENDS Naturals, FiniteSets
VARIABLES x, y
L == INSTANCE Wave31InstanceConstLib
Init == x = 0 /\ y \in {1, 2}
Next == /\ x' = (x + 1) % 2
        /\ y' \in {1, 2}
Inv == /\ L!Big \subseteq L!Big
       /\ \A r \in L!Big : r.a \in 1..3
       /\ \A r \in L!Recs : r.b \in {1, 2}
====

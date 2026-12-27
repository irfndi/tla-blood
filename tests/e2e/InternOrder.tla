---- MODULE InternOrder ----
EXTENDS Naturals, TLC, InternOrderBase
CONSTANTS A, B, Procs
VARIABLE x
Local == {"fig", "kiwi", "banana"}
Init == x = 0
Next == UNCHANGED x
Inv == /\ ToString(BaseS) = "{\"kiwi\", \"apple\"}"
       /\ (CHOOSE s \in Local : TRUE) = "kiwi"
       /\ (CHOOSE v \in {"y", "cherry", "k"} : TRUE) = "k"
       /\ (CHOOSE m \in {A, B} : TRUE) = B
       /\ ToString(Procs) = "{p3, p1, p2, \"s\"}"
       /\ ToString(DOMAIN BaseR) = "{\"b\", \"k\"}"
====

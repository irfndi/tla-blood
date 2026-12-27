---- MODULE ChooseRuntimeOrder ----
EXTENDS Naturals, Sequences
VARIABLES n, s
Init == n = 0 /\ s = {}
Next == /\ n < 2
        /\ s' = IF n = 0 THEN {"q" \o "x"} ELSE s \cup {"p" \o "y"}
        /\ n' = n + 1
Inv == n < 1 \/ (CHOOSE v \in s : TRUE) = "qx"
====

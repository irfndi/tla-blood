---- MODULE RetainedStringOrder ----
EXTENDS Naturals, Sequences, TLC
VARIABLES s, n
Init == s = "" /\ n = 0
Next == /\ n < 3
        /\ s' = IF n = 0 THEN "q" \o "x" \o "x"
                ELSE IF n = 1 THEN "q" \o "y"
                ELSE s
        /\ n' = IF n = 2 /\ (CHOOSE t \in {"q" \o "y", ("q" \o "x") \o "x"} : TRUE) = "q" \o "y"
                THEN 7
                ELSE n + 1
Inv == n # 7
====

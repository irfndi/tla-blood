---- MODULE CaseConjunction ----
EXTENDS Naturals

\* A bulleted conjunction that follows the arms of a CASE belongs to the
\* enclosing conjunction, not to the last arm.
VARIABLES pc, n

Init == pc = "run" /\ n = 0

Next == /\ pc = "run"
        /\ n < 3
        /\ CASE n = 0 -> TRUE
             [] n = 1 -> TRUE
             [] n = 2 -> TRUE
        /\ pc' = IF n = 2 THEN "done" ELSE pc
        /\ n' = n + 1

Spec == Init /\ [][Next]_<<pc, n>>

Inv == n \in 0..3
====

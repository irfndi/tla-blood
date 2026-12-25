---- MODULE ActionSubscriptDefs ----
EXTENDS Naturals

VARIABLES x, y

vars == <<x, y>>
Total == x + y

Inc == x < 2 /\ x' = x + 1 /\ y' = y
Wrap == x = 2 /\ x' = 0 /\ y' = y
Init == x = 0 /\ y = 3
Next == Inc \/ Wrap
Spec == Init /\ [][Next]_vars /\ WF_vars(Next)

LiveTotal == []<><<Wrap>>_Total
LiveVars == []<><<Wrap>>_vars
====

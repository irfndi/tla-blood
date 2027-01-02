---- MODULE BoxActionTemporal ----
EXTENDS Naturals

VARIABLE x

Init == x = 0
Next == IF x < 2 THEN x' = x + 1 ELSE UNCHANGED x
Spec == Init /\ [][Next]_x
BoxNext == [][\E i \in {1} : Next]_x

====

---- MODULE Wave132CaseNoMatch ----
VARIABLE x
Init == x = 0
Next == x' = x
Spec == Init /\ [][Next]_x
Inv == CASE x = 1 -> TRUE
====

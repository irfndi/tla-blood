---- MODULE Wave19FuncSetInit ----
VARIABLE x
Init == x \in [1..2 -> {0, 1}]
Next == UNCHANGED x
Spec == Init /\ [][Next]_x
Inv == TRUE
====

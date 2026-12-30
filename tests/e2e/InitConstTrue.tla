---- MODULE InitConstTrue ----
EXTENDS Naturals
Init == TRUE
Next == TRUE
Spec == Init /\ [][Next]_<<>>
Inv == 1 + 1 = 2 /\ ENABLED TRUE
====

---- MODULE ActionTuple ----
EXTENDS Naturals

VARIABLES a, b

vars == <<a, b>>

Init == a = 0 /\ b = 0

IncA == /\ a < 2
        /\ a' = a + 1
        /\ UNCHANGED <<b>>

IncB == /\ b < 2
        /\ b' = b + 1
        /\ UNCHANGED a

Stutter == UNCHANGED vars

Next == IncA \/ IncB \/ Stutter

Spec == Init /\ [][Next]_<<a, b>>

Inv == a <= 2 /\ b <= 2
====

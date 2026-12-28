---- MODULE Reg163BuiltinOpOverride ----
EXTENDS Naturals, Sequences, TLC
VARIABLE x
Init == /\ x = 1
        /\ IF 1 \o 2 = 3 THEN TRUE ELSE FALSE
Next == UNCHANGED x
Inv == TRUE
====

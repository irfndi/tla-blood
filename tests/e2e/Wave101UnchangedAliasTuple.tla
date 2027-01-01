---- MODULE Wave101UnchangedAliasTuple ----
EXTENDS Integers
VARIABLES x, y, z
pair == <<y, z>>
KeepAlias(a) == UNCHANGED <<a, x, y, pair>>
Init == x = 0 /\ y = 0 /\ z = 0
Next == \/ x = 0 /\ x' = 1 /\ UNCHANGED <<y, pair>>
        \/ x = 1 /\ y' = y + 1 /\ x' = 2 /\ UNCHANGED <<z>>
        \/ x = 2 /\ x' = 2 /\ KeepAlias(z)
Inv == x <= 2
====

---- MODULE Wave43EnabledInstance ----
EXTENDS Naturals
VARIABLE z, w
I == INSTANCE Wave43EnabledInstanceA WITH a <- z * 2, b <- <<z, w>>
Init == z = 0 /\ w = 0
Next == \/ I!P /\ z < 3 /\ z' = z + 1 /\ w' = w
        \/ I!R /\ w < 2 /\ w' = w + 1 /\ z' = z
Inv == I!T /\ I!S /\ I!Q
====

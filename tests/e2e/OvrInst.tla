---- MODULE OvrInst ----
EXTENDS OvrInner
MyStart == x \in {0, 1}
I == INSTANCE OvrInner
J == INSTANCE OvrInner WITH N <- 2
Spec == I!Init /\ [][Next]_x
Inv == J!Init \/ x > 1
====

---- MODULE CfgMultiConst ----
EXTENDS Naturals
CONSTANT A, B
VARIABLE x
Init == x = 0
Next == x' = 0 \/ x' = A \/ x' = B
Inv == x \in {0, A, B}
====

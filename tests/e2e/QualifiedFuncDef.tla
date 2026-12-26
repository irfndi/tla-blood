---- MODULE QualifiedFuncDef ----
EXTENDS Naturals
VARIABLE x
Bounded == INSTANCE TableModule WITH Limit <- 3, count <- x
Init == x = 0
Next == x < 3 /\ Bounded!Step
Inv == Bounded!Table[2] = 3
====

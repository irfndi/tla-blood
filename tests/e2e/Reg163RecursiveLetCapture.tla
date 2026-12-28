---- MODULE Reg163RecursiveLetCapture ----
EXTENDS Integers, FiniteSets, TLC
CONSTANT Nodes
F(x) ==
  LET RECURSIVE RS(_,_)
      RS(F0, D) == IF D = {}
                    THEN F0
                    ELSE LET d == CHOOSE d \in D : TRUE
                             S == 1
                         IN  RS(F0 @@ (d :> S), D \ {d})
  IN RS(<< >>, Nodes)
ASSUME F(1) = [n \in Nodes |-> 1]
VARIABLE x
Init == x = 1
Next == x' = x
Inv == TRUE
====

---- MODULE SymbolOpParam ----
EXTENDS Naturals, FiniteSets
OpToRel(_\prec_, S) == { ss \in S \X S : ss[1] \prec ss[2] }
Rel == OpToRel(<, 1..2)
Good == Rel \subseteq (1..2 \X 1..2)
VARIABLE x
Init == x = 0
Next == x' = x
Spec == Init /\ [][Next]_x
====

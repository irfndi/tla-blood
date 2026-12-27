---- MODULE Wave4CachedSet ----
EXTENDS Naturals, FiniteSets
VARIABLES x, y
ConstSet == {a \in 0..3 : TRUE} \X {0, 1}
Init == x = 0 /\ y = 0
Next == \/ /\ x < 3 /\ x' = x + 1 /\ y' = 1 - y
        \/ /\ x = 3 /\ x' = 0 /\ y' = 1 - y
Spec == Init /\ [][Next]_<<x, y>>
Inv == <<x, y>> \in ConstSet
====

---- MODULE Operators ----
EXTENDS Naturals, FiniteSets
CONSTANT Op(_), K
VARIABLES x, f
Init == /\ x = 0
        /\ f = (1 :> 10)
Next == /\ x < 1
        /\ x' = x + 1
        /\ f' = f @@ (2 :> 20)
Inv == /\ x <= 1
       /\ f[1] = 10
       /\ x \cdot 2 = x + x
       /\ (\E <<a, b>> \in {<<1, 2>>} : a = 1 /\ b = 2)
       /\ (LET G[T \in SUBSET {1, 2}] == Cardinality(T) IN G[{1}] = 1)
Spec == Init /\ [][Next]_<<x, f>>
====

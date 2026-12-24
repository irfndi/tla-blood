---- MODULE BagsOps ----
EXTENDS Naturals, Bags
VARIABLE x
B == (1 :> 1) @@ (2 :> 1)
C == B (+) (2 :> 2)
Init == x = 0 /\ BagIn(1, B) /\ C[2] = 3 /\ BagToSet(B) = {1, 2} /\ (<<>> @@ (3 :> 4))[3] = 4
Next == UNCHANGED x
Inv == x = 0
====

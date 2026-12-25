---- MODULE BagsPrecedence ----
EXTENDS Naturals, Bags
VARIABLE x
B == 1 :> 1 @@ 2 :> 1
C == B (+) (2 :> 2)
Init == x = 0 /\ B[2] = 1 /\ C[2] = 3 /\ BagToSet(B) = {1, 2}
Next == UNCHANGED x
Inv == x = 0
====

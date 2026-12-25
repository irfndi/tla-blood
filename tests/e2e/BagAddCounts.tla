---- MODULE BagAddCounts ----
EXTENDS Naturals, Bags
B == ((1 :> 2) @@ (2 :> 1)) (+) (2 :> 4)
VARIABLE x
Init == x = 0 /\ B[1] = 2 /\ B[2] = 5 /\ DOMAIN B = {1, 2} /\ ((1 :> 2) @@ (3 :> 4)) = ((3 :> 4) @@ (1 :> 2))
Next == UNCHANGED x
Inv == x = 0
====

---- MODULE Round6QualOpArg ----
EXTENDS Naturals
---- MODULE Source ----
CONSTANT k
Read == k + 1
Pair(v) == <<v, k>>
====
---- MODULE UseOp ----
CONSTANT F(_)
Val == F(4)
====
---- MODULE Bounds ----
CONSTANT candidate
VARIABLE limit
Keep == candidate <= limit
====
---- MODULE Batch ----
CONSTANT Filter(_)
Pick(s) == LET Apply(a) == Filter(a) IN Apply(s)
====
VARIABLES x
O(p) == INSTANCE Source WITH k <- p
C(G(_)) == INSTANCE UseOp WITH F <- G
S(i) == INSTANCE Bounds WITH candidate <- i, limit <- x
B(P(_)) == INSTANCE Batch WITH Filter <- P
Init == x = 0
Next == x' = (x + 1) % 4
Inv == /\ C(O!Read)!Val = 5
       /\ B(S!Keep)!Pick(x)
====

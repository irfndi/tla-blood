---- MODULE Wave26Ops ----
EXTENDS Naturals, Sequences, Functions, Relation, TLC, TLCExt, IOUtils, _Possible
VARIABLE x
T == [i \in 1..3 |-> i]
Init == x = 0
Next == x' = (x + 1) % 3
Spec == Init /\ [][Next]_x
Inv == /\ ~(CASE FALSE -> TRUE)
       /\ Restrict(<<1>>, {}) = <<>>
       /\ ~AssertError("anything", 1 + 1)
       /\ LET p == T IN p[x + 1] = x + 1
       /\ SelectSeq([i \in 1..3 |-> i], LAMBDA n: n = x + 1) = <<x + 1>>
       /\ IsReflexiveUnder(<=, {0, 1, 2, 3})
       /\ IsIrreflexiveUnder(<, {0, 1, 2, 3})
       /\ ~("K" \in DOMAIN IOEnv)
====

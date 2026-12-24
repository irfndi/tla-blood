---- MODULE CfgSymmetry ----
EXTENDS Naturals, TLC
CONSTANT Proc
VARIABLE votes
Init == votes = [p \in Proc |-> 0]
Next == \E p \in Proc : votes[p] = 0 /\ votes' = [votes EXCEPT ![p] = 1]
Spec == Init /\ [][Next]_votes
Inv == TRUE
Sym == Permutations(Proc)
PostBad == FALSE
====

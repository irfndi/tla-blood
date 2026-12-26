---- MODULE Round7PureQuantLet ----
EXTENDS Naturals
VARIABLES A, pc

PermsOf(Arr) ==
  LET Automorphism(S) == { f \in [S -> S] : \A y \in S : \E x \in S : f[x] = y }
      f ** g == [x \in DOMAIN g |-> f[g[x]]]
  IN { Arr ** f : f \in Automorphism(DOMAIN Arr) }

Init == A \in [1..3 -> 1..2] /\ pc = "a"
Next == (pc = "a" /\ \E p \in PermsOf(A) : A' = p /\ pc' = "b")
     \/ (pc = "b" /\ UNCHANGED <<A, pc>>)
====

---- MODULE Wave124RecursiveLetMemo ----
EXTENDS Integers, FiniteSets
CONSTANT N
S == 1..N
Cand == {<<i, i + 1>> : i \in 1..N-1}
VARIABLE E
Init == E = {}
Next == \/ \E e \in Cand \ E : E' = E \cup {e}
        \/ E = Cand /\ UNCHANGED E
Rel == [x, y \in S |-> <<x, y>> \in E]
TransitiveClosure(R, S) ==
  LET N == Cardinality(S)
      trcl[n \in Nat] ==
          [x,y \in S |-> IF n=0 THEN R[x,y]
                         ELSE \/ trcl[n-1][x,y]
                              \/ \E z \in S : trcl[n-1][x,z] /\ trcl[n-1][z,y]]
  IN  trcl[N]
Inv == TransitiveClosure(Rel, S)[1, N] <=> E = Cand
====

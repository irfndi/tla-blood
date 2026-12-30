---- MODULE SymViewLeastState ----
EXTENDS Naturals, TLC
CONSTANTS p1, p2
VARIABLES s, done
Procs == {p1, p2}
Init == s \in [Procs -> 0..1] /\ done \in [Procs -> 0..1]
Next == \E p \in Procs :
          /\ s[p] < 2
          /\ s' = [s EXCEPT ![p] = @ + 1]
          /\ done' = [done EXCEPT ![p] = 1 - @]
View == s
Sym == Permutations(Procs)
====

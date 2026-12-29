---- MODULE Wave27EvalFastPaths ----
EXTENDS Naturals, FiniteSets
VARIABLES s, n
Init == s \subseteq {1, 2} /\ n = 0
Next ==
  /\ n < 2
  /\ (n = 0 \/ n = 0 \/ n < 5)
  /\ UNCHANGED s
  /\ n' = n + 1
Inv == s \subseteq {1, 2} /\ ({1, 2} \in kSubset(2, Nat)) /\ ~({1, 2, 3} \in kSubset(2, Nat))
====

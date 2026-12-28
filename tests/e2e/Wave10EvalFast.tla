---- MODULE Wave10EvalFast ----
EXTENDS Naturals, FiniteSets
VARIABLE x, s, f
Merge(a, b) == (a \cup b) \cap (a \cup b)
Init ==
  /\ x = 0
  /\ s = {1, 2}
  /\ f = [i \in 1..2 |-> {i}]
Next ==
  /\ x < 3
  /\ x' = x + 1
  /\ s' = (s \cup {x'}) \ {1}
  /\ f' = [f EXCEPT ![1] = Merge(f[1], {x'})]
  /\ x' > 0
Inv ==
  /\ x <= 3
  /\ s \subseteq {0, 1, 2, 3}
  /\ \A i \in 1..2 : f[i] \subseteq {0, 1, 2, 3} /\ Merge(f[i], {x}) = f[i] \cup {x}
====

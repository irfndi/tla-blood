---- MODULE Wave11EvalOr ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next ==
  /\ x < 2
  /\ (x = 0 \/ x = 0 \/ x < 5)
  /\ x' = x + 1
Inv == x <= 2
====

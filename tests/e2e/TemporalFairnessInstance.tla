---- MODULE TemporalFairnessInstance ----
EXTENDS Naturals
VARIABLE outerX
---- MODULE Inner ----
  VARIABLE x
  Step == x < 3 /\ x' = x + 1
  Fairness == WF_x(Step)
====
Svc == INSTANCE Inner WITH x <- outerX
Init == outerX = 0
Step == (\/ Svc!Step \/ (~ENABLED Svc!Step /\ UNCHANGED outerX))
Spec == Init /\ [][Step]_outerX /\ Svc!Fairness
Prop == <>(outerX = 3)
====

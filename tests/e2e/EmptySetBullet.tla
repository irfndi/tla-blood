---- MODULE EmptySetBullet ----
EXTENDS FiniteSets, Sequences
VARIABLE s
M ==
  /\ \A j \in {} : s = {}
  /\ s' = <<>>
Init == s = <<1>>
Next == M
====

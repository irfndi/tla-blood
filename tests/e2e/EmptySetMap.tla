---- MODULE EmptySetMap ----
VARIABLES bad, s
Init == s = 1 /\ bad = {}
Next == bad' = {"a" : x \in {}} /\ s' = s
NoBad == bad = {}
====

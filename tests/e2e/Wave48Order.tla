---- MODULE Wave48Order ----
EXTENDS Naturals, FiniteSets
VARIABLES s
Init == s = {}
Next == s' \in SUBSET(1..3)
Bad == s /= {3}
====

---- MODULE TemporalRefinement ----
EXTENDS Integers
VARIABLES pc, counter
vars == <<pc, counter>>
Init == pc = [t \in 1..2 |-> "start"] /\ counter = 0
Next == pc' = [pc EXCEPT ![1] = "inc"] /\ counter' = counter
Spec == Init /\ [][Next]_vars
MappedPC == [t \in 1..2 |-> IF pc[t] = "inc" THEN "start" ELSE pc[t]]
M == INSTANCE TemporalRefineAbs WITH apc <- MappedPC, ac <- counter
Refinement == M!Spec
====

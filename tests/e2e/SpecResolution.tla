---- MODULE SpecResolution ----
EXTENDS Naturals
VARIABLES x, y
vars == <<x, y>>

Init == x = 0 /\ y = FALSE
Inc == x < 4 /\ x' = x + 1 /\ y' = ~y
Reset == x = 4 /\ x' = 0 /\ y' = y
Next == Inc \/ Reset
Spec == Init /\ [][Next]_vars
Fair == WF_vars(Next)
LiveAlias == /\ Fair /\ Fair
FairSpec == Spec /\ LiveAlias
Inv == x <= 4
InvFail == x < 3
====

---- MODULE GraphsCycleReach ----
EXTENDS Naturals, Graphs

VARIABLE x

Cycle == [node |-> {1, 2, 3}, edge |-> {<<1, 2>>, <<2, 3>>, <<3, 1>>}]
FanIn == [node |-> {1, 2, 3, 4}, edge |-> {<<1, 2>>, <<2, 4>>, <<3, 4>>}]

Init == x = 0
Next == UNCHANGED x

Inv == /\ Ancestors(Cycle, 1) = {1, 2, 3}
       /\ Descendants(Cycle, 1) = {1, 2, 3}
       /\ Ancestors(Cycle, 2) = {1, 2, 3}
       /\ Descendants(Cycle, 2) = {1, 2, 3}
       /\ Ancestors(FanIn, 4) = {1, 2, 3}
       /\ Descendants(FanIn, 1) = {2, 4}
       /\ Ancestors(FanIn, 1) = {}
       /\ <<1, 2, 3>> \in Path(Cycle)
       /\ IsStronglyConnected(Cycle)
       /\ ~IsStronglyConnected(FanIn)
====

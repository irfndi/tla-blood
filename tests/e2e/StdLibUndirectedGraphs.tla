---- MODULE StdLibUndirectedGraphs ----
EXTENDS Naturals, UndirectedGraphs
VARIABLE x
UG == [node |-> {1, 2}, edge |-> {{1, 2}}]
Init == x = 0
Next == UNCHANGED x
Inv == /\ IsUndirectedGraph(UG)
       /\ IsLoopFreeUndirectedGraph(UG)
       /\ AreConnectedIn(1, 2, UG)
       /\ AreConnectedIn(2, 1, UG)
       /\ IsStronglyConnected(UG)
       /\ ConnectedComponents(UG) = {{1, 2}}
====
INIT Init
NEXT Next
INVARIANT Inv

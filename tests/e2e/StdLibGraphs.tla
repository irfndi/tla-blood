---- MODULE StdLibGraphs ----
EXTENDS Naturals, Graphs
VARIABLE x
G == [node |-> {1, 2}, edge |-> {<<1, 2>>}]
Init == x = 0
Next == UNCHANGED x
Inv == /\ IsDirectedGraph(G)
       /\ Transpose(G).edge = {<<2, 1>>}
       /\ Successors(G, 1) = {2}
       /\ Predecessors(G, 2) = {1}
       /\ AllSuccessors(G, {1}) = {2}
       /\ AllPredecessors(G, {2}) = {1}
       /\ OutDegree(G, 1) = 1
       /\ InDegree(G, 2) = 1
       /\ Roots(G) = {1}
       /\ Leaves(G) = {2}
       /\ AreConnectedIn(1, 2, G)
       /\ ~AreConnectedIn(2, 1, G)
       /\ ~IsStronglyConnected(G)
       /\ IsTreeWithRoot(G, 2)
       /\ Ancestors(G, 2) = {1}
       /\ Descendants(G, 1) = {2}
       /\ IsDag(G)
       /\ ~HasCycle(G)
       /\ IsBipartiteWithPartitions(G, {1}, {2})
       /\ ConnectionsIn(G)[1, 2]
       /\ GraphUnion(G, [node |-> {3}, edge |-> {}]).node = {1, 2, 3}
====
INIT Init
NEXT Next
INVARIANT Inv

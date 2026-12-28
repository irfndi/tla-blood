---- MODULE Wave9GraphQuantifier ----
EXTENDS Naturals, UndirectedGraphs
Graphs == {[node |-> {1}, edge |-> {}],
           [node |-> {1, 2}, edge |-> {{1, 2}}]}
ASSUME \A g \in Graphs :
            /\ AreConnectedIn(1, 2, g) = ({1, 2} \subseteq g.node)
            /\ ConnectedComponents(g) = {g.node}
====

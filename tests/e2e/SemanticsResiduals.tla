---- MODULE SemanticsResiduals ----
EXTENDS Naturals, Sequences, FiniteSets, TLC
VARIABLE x
Init == x = 0
Next == x' = x
Inv == x = 0
G(n, e) == [node |-> n, edge |-> e]
ASSUME ToString([s \in {"", "c"} |-> 1]) = "(\"\" :> 1 @@ \"c\" :> 1)"
ASSUME ToString("a b" :> 1) = "(\"a b\" :> 1)"
ASSUME ToString("_" :> 1) = "(\"_\" :> 1)"
ASSUME ToString("1a" :> 1) = "[1a |-> 1]"
ASSUME ToString("WF_x" :> 1) = "(\"WF_x\" :> 1)"
ASSUME ToString([a |-> 1, b2 |-> 2]) = "[a |-> 1, b2 |-> 2]"
ASSUME FoldLeft(+, 1, [n \in 1..250 |-> n]) = 31376
ASSUME FoldLeft(+, 0, <<>>) = 0
ASSUME FoldRight(-, <<1, 2, 3>>, 0) = 2
ASSUME IsInjective(<<1, 2, 3>>) /\ ~IsInjective(<<1, 1>>)
ASSUME Range([a |-> 1, b |-> 3]) = {1, 3}
ASSUME IsPrefix("ab", "abc") /\ ~IsPrefix("b", "abc")
ASSUME {1, 2} \in kSubset(2, Nat) /\ {1, 2, 3} \notin kSubset(2, Nat)
ASSUME Cardinality({p \in Seq({1, 2, 3, 4}) : Len(p) = 4}) = 256
ASSUME Cardinality(SimplePath(G(1..4, (1..4) \X (1..4)))) = 64
ASSUME AreConnectedIn(1, 3, G({1, 2, 3}, {<<1, 2>>, <<2, 3>>}))
ASSUME ~AreConnectedIn(3, 1, G({1, 2, 3}, {<<1, 2>>, <<2, 3>>}))
ASSUME IsStronglyConnected(G({1, 2}, {<<1, 2>>, <<2, 1>>}))
ASSUME ConnectedComponents(G(1..6, {{1, 6}, {2, 5}, {5, 6}})) = {{3}, {4}, {1, 2, 5, 6}}
ASSUME SubBag([a |-> 2, b |-> 1]) = {<<>>, [a |-> 1], [a |-> 2], [b |-> 1], [a |-> 1, b |-> 1], [a |-> 2, b |-> 1]}
ASSUME ~IsABag([a |-> 0]) /\ IsABag([a |-> 1])
====

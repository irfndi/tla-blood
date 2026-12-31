---- MODULE Wave76NestedFuncSet ----
EXTENDS Naturals

VARIABLE x

Init == x = 0
Next == x' = x
Spec == Init /\ [][Next]_x

Vars == {1, 2}
Row == [i \in Vars |-> IF i = 1 THEN 0 ELSE 1]
Good == [i \in Vars |-> Row]
Partial == [i \in {1} |-> Row]
BadVal == [i \in Vars |-> IF i = 1 THEN [j \in Vars |-> 2] ELSE Row]
Mixed == [i \in Vars |-> IF i = 1 THEN Row ELSE [j \in Vars |-> j - 1]]

Inv ==
  /\ Good \in [Vars -> [Vars -> 0..1]]
  /\ Partial \notin [Vars -> [Vars -> 0..1]]
  /\ BadVal \notin [Vars -> [Vars -> 0..1]]
  /\ Mixed \in [Vars -> [Vars -> {0, 1}]]

====

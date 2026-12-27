---- MODULE StringTokenSetMember ----
EXTENDS Integers, FiniteSets
Nodes == 1 .. 5
U == [phase : {"up"}, sndr : Nodes, reply : {"yes", "no"}, prune : BOOLEAN]
upMsg(s, r, p) == [phase |-> "up", sndr |-> s, reply |-> r, prune |-> p]
VARIABLE x
Init == x = {}
Act(n) == /\ x' = IF x = {} THEN {upMsg(IF n > 0 THEN n ELSE 1, "no", FALSE)} ELSE x
Next == \E n \in Nodes : Act(n)
Spec == Init /\ [][Next]_x
Inv == /\ \A m \in x : m \in U
       /\ upMsg(2, "no", FALSE) \in U
       /\ LET y == upMsg(4, "no", FALSE) IN y \in U
====

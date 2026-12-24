---- MODULE FunctionFilterMembership ----
EXTENDS Naturals
VARIABLE x
Init == x = [i \in 1..10 |-> 1]
Next == UNCHANGED x
Good == {f \in [1..10 -> 1..10] : f[1] = 1}
Bad == {f \in [1..10 -> 1..10] : f[1] = 2}
InvGood == x \in Good
InvBad == x \in Bad
Spec == Init /\ [][Next]_x
====

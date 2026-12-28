---- MODULE Wave20NestedLiveness ----
EXTENDS Naturals
VARIABLE x
Init == x = 1
Next == x' = x + 1
Spec == Init /\ [][Next]_x
AtMostOnce == [](x > 1 => [](x > 2))
====

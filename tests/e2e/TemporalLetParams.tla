---- MODULE TemporalLetParams ----
EXTENDS Naturals
VARIABLE x
x0 == x
Init == x = TRUE
Next == x' = ~x
Spec == Init /\ [][Next]_x0
x3(arg) == arg
Prop == LET x1(x2(_)) == x2([][x']_x0) IN x1(x3)
Stable == [][LET counts[index \in {1}] == x IN UNCHANGED counts[1]]_x
====

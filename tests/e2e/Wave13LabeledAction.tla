---- MODULE Wave13LabeledAction ----
EXTENDS Integers, FiniteSets
VARIABLE x
Init == x = 0
Next == x < 2 /\ x' = x + 1
Pair(p, q) == <<p, q>>
Spec == Init /\ [][Next]_(Pair(x, x)) /\ WF_x(Next) /\ WF_(<<10, 20>>[x + 3])(FALSE)
Prop == L :: []<>(x = 2)
Inv == x \in 0..2
====

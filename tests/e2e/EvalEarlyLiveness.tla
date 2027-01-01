---- MODULE EvalEarlyLiveness ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == x < 3 /\ x' = x + 1
Inv == IF x = 2 THEN <<1>>[2] = 1 ELSE TRUE
Prop == L :: [](x = 0)
Spec == Init /\ [][Next]_x
====

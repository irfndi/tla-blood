---- MODULE Wave19WfFalse ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == x' = (x + 1) % 2
Spec == Init /\ [][Next]_x
Prop == WF_FALSE(x < 1)
====

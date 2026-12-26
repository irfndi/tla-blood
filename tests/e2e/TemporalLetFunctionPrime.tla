---- MODULE TemporalLetFunctionPrime ----
EXTENDS Naturals
VARIABLE x

Init == x = 0
Next == x < 3 /\ x' = x + 1

Spec == Init /\ [][Next]_x
Prop == [][LET f(v) == x + v IN f(1)' = f(1)]_x
====

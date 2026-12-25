---- MODULE TemporalInstanceParam ----
EXTENDS Naturals
VARIABLE x
I(k) == INSTANCE TemporalInstanceParamInner WITH K <- k
Init == x = 0
Next == x' = (x + 1) % 3
Spec == Init /\ [][Next]_x
Prop == I(1)!Reaches /\ I(5)!Reaches
====

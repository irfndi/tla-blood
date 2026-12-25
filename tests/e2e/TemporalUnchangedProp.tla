---- MODULE TemporalUnchangedProp ----
EXTENDS Naturals
VARIABLE x, y
Init == x = 0 /\ y = 0
Next == x < 2 /\ x' = x + 1 /\ y' = y - 1
Spec == Init /\ [][Next]_<<x, y>>
constantCount == UNCHANGED (x + y)
P == [][constantCount]_<<x, y>>
====

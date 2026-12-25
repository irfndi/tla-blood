---- MODULE TemporalIfDivZero ----
\* A division-by-zero error in a temporal IF condition counts as false.
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == x' = x
Spec == Init /\ [][Next]_x
Prop == (IF 1 = x % x THEN <>FALSE ELSE FALSE) ~> FALSE
====

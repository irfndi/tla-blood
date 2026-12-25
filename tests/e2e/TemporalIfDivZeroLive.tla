---- MODULE TemporalIfDivZeroLive ----
\* With the failing IF condition treated as false, <>(IF ... THEN <>FALSE
\* ELSE FALSE) is <>FALSE, so the property is violated.
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == x' = x
Spec == Init /\ [][Next]_x
Prop == <>(IF 1 = x % x THEN <>FALSE ELSE FALSE)
====

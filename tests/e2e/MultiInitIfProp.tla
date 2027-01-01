---- MODULE MultiInitIfProp ----
EXTENDS Integers
VARIABLES x
Init == x = 0 \/ x = 1
Next == UNCHANGED x
Prop == IF x = 0 THEN <>(x = 0) ELSE <>(x = 1)
Spec == Init /\ [][Next]_x
====

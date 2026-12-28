---- MODULE Wave22UnchangedAlias ----
EXTENDS Integers
VARIABLE x, z
Init == x = 0 /\ z = 0
Next == (x' = IF x = 0 THEN 1 ELSE 0) /\ z' = z
Spec == Init /\ [][Next]_<<x, z>>
A == x' = 0 /\ UNCHANGED z
y == IF x = 0 THEN "busy" ELSE IF x = 1 THEN "busy" ELSE "rdy"
Prop == Init /\ [][A]_<<z, y>>
====

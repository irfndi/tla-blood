---- MODULE Wave40InvariantPlan ----
EXTENDS Integers
VARIABLE x
ConstTrue == 1 + 1 = 2
ConstFalse == 1 + 1 = 3
Inv == /\ ConstTrue
       /\ x <= 2
       /\ (ConstFalse \/ x >= 0)
Never == ConstFalse \/ x <= 2
Init == x = 0
Next == x' = IF x < 2 THEN x + 1 ELSE x
Spec == Init /\ [][Next]_x
Prop == x <= 2
====

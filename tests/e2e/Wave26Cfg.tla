---- MODULE Wave26Cfg ----
EXTENDS Naturals, Sequences
CONSTANT _++_, Plus(_, _)
VARIABLE x
PlusPlus(a, b) == <<a, b>>
z ^+ == z + 1
Init == x = 0
Next == x' = IF x < 2 THEN x + 1 ELSE 0
Inv == /\ (2 ++ x) = <<2, x>>
       /\ Plus(2, x) = 2 + x
       /\ 1 \o 2 = 3
       /\ x ^+ = x + 1
Inv2 == x \in 0..2
====

---- MODULE LivenessComplement ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == x' = (x + 1) % 4
Spec == Init /\ [][Next]_x
P == x = 0
Bad == [] (<>P /\ (P \/ []~P))
====

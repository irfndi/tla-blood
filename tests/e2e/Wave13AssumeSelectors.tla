---- MODULE Wave13AssumeSelectors ----
EXTENDS Integers, FiniteSets
VARIABLE x
Tup == <<11, <<22, 33>>, 44>>
THEOREM Thm1 == \A i \in 1..3 : i >= 1
ASSUME Tup!2 = <<22, 33>>
Init == x = 0
Next == x < 3 /\ x' = x + 1
Inv == Tup!1 = 11 /\ Tup!2!>> = 33 /\ Thm1
====

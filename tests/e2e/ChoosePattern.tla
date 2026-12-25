---- MODULE ChoosePattern ----
EXTENDS Integers
VARIABLE x
Init == x = (CHOOSE <<i, j>> \in {1, 2} \X {3, 4} : (i < 2) /\ (j = i + 2))
Next == UNCHANGED x
Inv == x = <<1, 3>>
====

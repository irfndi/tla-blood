---- MODULE Wave5SharedProps ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x' = 1 - x
Spec == Init /\ [][Next]_x
PropGood == [](x <= 1)
PropBad == [](x = 0)
PropGood2 == [](x >= 0)
====

---- MODULE PropAliasName ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == x' = (x + 1) % 4
Spec == Init /\ [][Next]_x
Q == [](x < 2)
Conj == Q
Prop == Conj
Pair == [](x < 2) /\ [](x < 3)
Split == Pair
====

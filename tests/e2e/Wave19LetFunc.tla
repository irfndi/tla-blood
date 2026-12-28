---- MODULE Wave19LetFunc ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Spec == Init /\ [][Next]_x
Inv == LET B == {}
           C[i \in B] == 17
           D[i \in 1..3] == i * 2
       IN /\ C = <<>>
          /\ D[2] = 4
          /\ D = [i \in 1..3 |-> i * 2]
====

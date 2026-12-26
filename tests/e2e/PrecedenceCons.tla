---- MODULE PrecedenceCons ----
EXTENDS Naturals, FiniteSets
Good == (3 :> 3 % 2) = [k \in {3} |-> 1] /\ (1 :> 2 @@ [k \in {1} |-> 3]) = [k \in {1} |-> 2]
VARIABLE x
Init == x = 0
Next == x' = x
Spec == Init /\ [][Next]_x
====

---- MODULE Wave21IfBranchPrecedence ----
EXTENDS Integers
VARIABLE x
Init == x \in 0..2
Next == x' = (x + 1) % 3
Spec == Init /\ [][Next]_x
Inv == \A i \in 0..2 :
         IF i = 0
         THEN i = 0 => x >= 0
         ELSE i # 0 /\ \A j \in 0..2 : i \in {j} => i = j
Prop == IF FALSE THEN (x = 0) ~> (x = 1) ELSE TRUE
====

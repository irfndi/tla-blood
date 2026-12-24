---- MODULE ChooseUnbounded ----
EXTENDS Integers
VARIABLE n
N == 3
NoSuch == CHOOSE v : v \notin 1..N
Init == n = NoSuch
Next == UNCHANGED n
Inv == n \notin 1..N
Spec == Init /\ [][Next]_n
====

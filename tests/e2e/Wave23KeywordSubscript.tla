---- MODULE Wave23KeywordSubscript ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == x < 2 /\ x' = x + 1
Spec == Init /\ [][Next]_x /\ WF_FALSE(x' = x)
PropFalse == [][x' = x]_FALSE
PropTrue == [][x' = x]_TRUE
====

---- MODULE Wave23EmptyChoose ----
EXTENDS Naturals
VARIABLE x
RECURSIVE Skip(_, _)
Skip(k, unused) == IF k = 0 THEN 0 ELSE 1 + Skip(k - 1, unused)
Init == x = Skip(2, CHOOSE i \in {} : TRUE)
Next == x' = x
Spec == Init /\ [][Next]_x
====

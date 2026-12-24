---- MODULE ConstTable ----
EXTENDS Naturals, FiniteSets

VARIABLE x

Table == { <<a, b>> : a \in 1..30, b \in 1..30 }
Size == Cardinality(Table)

Init == x = 0
Next == Size = 900 /\ x' = IF x < 3 THEN x + 1 ELSE x
Spec == Init /\ [][Next]_x
Inv == Size = 900 /\ x <= 3
====

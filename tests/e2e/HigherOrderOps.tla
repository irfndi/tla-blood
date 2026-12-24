---- MODULE HigherOrderOps ----
EXTENDS Naturals
VARIABLE x
RECURSIVE Fold(_, _, _)
Fold(Op(_, _), k, acc) == IF k = 0 THEN acc ELSE Fold(Op, k - 1, Op(acc, k))
Add(a, b) == a + b
Init == x = Fold(Add, 3, 0)
Next == x' = IF x < 10 THEN x + 1 ELSE x
Inv == x <= 12
====

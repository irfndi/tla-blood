---- MODULE CustomInfixOps ----
EXTENDS Naturals
VARIABLE x
a ++ b == a + b + 1
a ** b == a * b
a $$ b == a - b
a (.) b == a + b
a \oslash b == a + b + 1
Init == x = (1 ++ 2) $$ (2 ** 1)
Next == x' = IF x < 8 THEN x (.) 2 ELSE x
Inv == x <= 10
====

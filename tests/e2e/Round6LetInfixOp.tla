---- MODULE Round6LetInfixOp ----
EXTENDS Naturals
VARIABLES x
Init == x = 0
Next == LET a \prec b == a < b
           IN IF x \prec 3 THEN x' = x + 1 ELSE x' = 0
Inv == x <= 3
====

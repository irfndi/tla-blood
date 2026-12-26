---- MODULE BuiltinShadow ----
EXTENDS Naturals
VARIABLE x
SumSet(S) == 99
Init == x = SumSet({1,2})
Next == x' = x
Inv == x = 99
====

---- MODULE Wave102ExprPlanLenDomain ----
EXTENDS Integers, Sequences
VARIABLE xs
Init == xs = <<1, 2>>
Next == UNCHANGED xs
LenInv == Len(xs) = 2
DomainInv == \A i \in DOMAIN xs: xs[i] \in 1..2
BuiltinInv == \A i \in DOMAIN xs: xs[i] \in Int
====

---- MODULE Tlab207QuantifyRange ----
EXTENDS Integers, TLC, TLCExt, FiniteSets, FiniteSetsExt
ASSUME LET S == 1..2000000 IN Quantify(S, LAMBDA s: TRUE) = Cardinality(S)
VARIABLE x
Init == x = 0
Next == x' = x
Inv == x = 0
====

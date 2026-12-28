---- MODULE LargeRangeQuantify ----
EXTENDS Integers, FiniteSetsExt
VARIABLE x
BigRange == 1..2000000
ASSUME LET S == BigRange
       IN /\ Quantify(S, LAMBDA s: TRUE) = 2000000
          /\ Quantify(S, LAMBDA s: FALSE) = 0
          /\ Cardinality(S) = 2000000
          /\ Quantify(1..2000000, LAMBDA s: TRUE) = Cardinality(1..2000000)
Init == x = 0
Next == x' = x
====

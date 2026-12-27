---- MODULE QuantifierErrorPropagation ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == \E p \in {1} : x' = (CHOOSE n \in Int : TRUE)
====

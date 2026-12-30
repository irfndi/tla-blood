---- MODULE Tlab207FunctionSetEq ----
EXTENDS Integers
VARIABLE x
Init == x = 0
Next == x' = x
Inv == [{"a", "bc"} -> {1, 2, 3}] = [bc : {1, 2, 3}, a : {1, 2, 3}]
====

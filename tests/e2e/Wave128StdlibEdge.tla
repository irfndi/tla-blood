---- MODULE Wave128StdlibEdge ----
EXTENDS Integers, Sequences, FiniteSets, TLC, TLCExt, Bitwise, Randomization, Combinatorics
ASSUME shiftR(8, 32) = 8
ASSUME shiftR(8, 33) = 4
ASSUME shiftR(8, -1) = 0
ASSUME shiftR(-1, 32) = -1
ASSUME shiftR(-1, 33) = 2147483647
ASSUME shiftR(2147483647, 31) = 0
ASSUME shiftR(-1, 30) = 3
ASSUME RandomSetOfSubsets(2, 0, 1..3) = {{}}
ASSUME RandomSubset(0, 1..3) = {}
ASSUME AssertError("The first argument of choose should be a natural number, but instead it is:\n-1", choose(-1, 2))
ASSUME AssertError("The second argument of choose should be a natural number, but instead it is:\n\"a\"", choose(1, "a"))
ASSUME AssertError("Overflow when computing 40choose20", choose(40, 20))
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Inv == x = 0
====

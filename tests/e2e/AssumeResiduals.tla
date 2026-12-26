---- MODULE AssumeResiduals ----
EXTENDS Integers, FiniteSets, TLC, Bags, BagsExt, Bitwise, DyadicRationals, Statistics

VARIABLE x

Init == x = 0
Next == x' = x

ASSUME {Nat, Int} = {Int, Nat}
ASSUME (CHOOSE s \in {{Int}, {Nat}} : TRUE) = {Nat}
ASSUME <<1, 2>> \sqsubseteq <<1, 2>>
ASSUME Not(5) = 2 /\ Not(8) = 7 /\ Not(256) = 255
ASSUME ChiSquare([i \in 1..6 |-> i], [i \in 1..6 |-> i], "0.05")
ASSUME ~ChiSquare([i \in 1..6 |-> 6], [i \in 1..6 |-> i], "0.45")
ASSUME Half(One) = [num |-> 1, den |-> 2]
ASSUME Add([num |-> 1, den |-> 2], [num |-> 1, den |-> 2]) = One
NamedAssume == 1 + 1 = 2
ASSUME NamedAssume

====

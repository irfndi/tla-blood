---- MODULE Wave127Randomization ----
EXTENDS Integers, FiniteSets
INSTANCE Randomization
VARIABLE x
S == 1..4
ASSUME RandomElement(S) \in S
ASSUME Cardinality(RandomSubset(2, S)) = 2
ASSUME RandomSubset(2, S) \subseteq S
ASSUME \A T \in RandomSetOfSubsets(3, 2, S) : T \subseteq S
Init == x = 0
Next == UNCHANGED x
Inv == x = 0
====

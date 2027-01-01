---- MODULE Wave126RandomSubsetAssume ----
EXTENDS Integers
INSTANCE Randomization
MaxInt == 2147483647
SingletonOf(T, S) == T \subseteq S /\ T # {} /\ \A x, y \in T : x = y
ASSUME SingletonOf(RandomSubset(1, 1..(MaxInt - 1)), 1..(MaxInt - 1))
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Inv == x = 0
====

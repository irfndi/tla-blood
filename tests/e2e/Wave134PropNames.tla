---- MODULE Wave134PropNames ----
EXTENDS Integers, TLC

CONSTANTS a, b
S == {a, b}
Symm == Permutations(S)
VARIABLE x
Init == x \in S
Next == x' \in S
Spec == Init /\ [][Next]_x
Inner == <>[][x' = x]_x
AliasProp == Inner
prop_1 == Inner
neg_prop_1 == ~(Inner)
=============================================================================

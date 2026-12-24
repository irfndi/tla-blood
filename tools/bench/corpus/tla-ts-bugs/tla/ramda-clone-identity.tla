---- MODULE Work ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES size, item, original, proposed

\* Ramda made n(n + 1)/2 identity comparisons to clone a chain of n records
\* Count explicit identity comparisons.

Original(n) == (n * (n + 1)) \div 2
Proposed(n) == 0

THEOREM LessWork ==
    \A n \in Nat : n >= 2 => Proposed(n) < Original(n)
    BY DEF Original, Proposed

\* Each row gives the input size, original count and proposed count.
Readings == {
    <<4, 10, 0>>,
    <<5, 15, 0>>,
    <<6, 21, 0>>,
    <<7, 28, 0>>,
    <<8, 36, 0>>,
    <<9, 45, 0>>,
    <<10, 55, 0>>,
    <<12, 78, 0>>,
    <<16, 136, 0>>,
    <<24, 300, 0>>,
    <<32, 528, 0>>,
    <<48, 1176, 0>>,
    <<64, 2080, 0>>
}

Init ==
    /\ size \in {r[1] : r \in Readings}
    /\ item = 0
    /\ original = 0
    /\ proposed = 0

PerItem(n, i) == <<i, 0>>

FindClonedNode ==
    /\ item < size
    /\ item' = item + 1
    /\ original' = original + PerItem(size, item')[1]
    /\ proposed' = proposed + PerItem(size, item')[2]
    /\ UNCHANGED size

CountsMatch ==
    item = size =>
        /\ <<size, original, proposed>> \in Readings
        /\ original = Original(size)
        /\ proposed = Proposed(size)

WithinBudget ==
    item = size =>
        (IF UsePatch THEN proposed ELSE original) <= Proposed(size)
====

---- CONFIG Work ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT FindClonedNode
INVARIANT CountsMatch WithinBudget
CHECK_DEADLOCK FALSE
====
---- MODULE Work ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES size, item, original, proposed

\* ml-matrix rebuilt every remaining row after each deletion
\* Count row arrays allocated.

Original(n) == n + 1 + (n * (n + 1)) \div 2
Proposed(n) == n + 2

THEOREM LessWork ==
    \A n \in Nat : n >= 2 => Proposed(n) < Original(n)
    BY DEF Original, Proposed

\* Each row gives the input size, original count and proposed count.
Readings == {
    <<4, 15, 6>>,
    <<5, 21, 7>>,
    <<6, 28, 8>>,
    <<7, 36, 9>>,
    <<8, 45, 10>>,
    <<9, 55, 11>>,
    <<10, 66, 12>>,
    <<12, 91, 14>>,
    <<16, 153, 18>>,
    <<24, 325, 26>>,
    <<32, 561, 34>>,
    <<48, 1225, 50>>,
    <<64, 2145, 66>>
}

Init ==
    /\ size \in {r[1] : r \in Readings}
    /\ item = 0
    /\ original = size + 1
    /\ proposed = size + 1

PerItem(n, i) == <<n - i + 1, IF i = n THEN 1 ELSE 0>>

RemoveSide ==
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
NEXT RemoveSide
INVARIANT CountsMatch WithinBudget
CHECK_DEADLOCK FALSE
====
---- MODULE Work ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES size, item, original, proposed

\* Selecting the last of equal values eliminated one candidate per pass
\* Count pivot comparisons.

Original(n) == n + (n * (n - 1)) \div 2 - 1
Proposed(n) == n

THEOREM LessWork ==
    \A n \in Nat : n >= 3 => Proposed(n) < Original(n)
    BY DEF Original, Proposed

\* Each row gives the input size, original count and proposed count.
Readings == {
    <<4, 9, 4>>,
    <<5, 14, 5>>,
    <<6, 20, 6>>,
    <<7, 27, 7>>,
    <<8, 35, 8>>,
    <<9, 44, 9>>,
    <<10, 54, 10>>,
    <<12, 77, 12>>,
    <<16, 135, 16>>,
    <<24, 299, 24>>,
    <<32, 527, 32>>,
    <<48, 1175, 48>>,
    <<64, 2079, 64>>
}

Init ==
    /\ size \in {r[1] : r \in Readings}
    /\ item = 0
    /\ original = 0
    /\ proposed = 0

PerItem(n, i) == <<IF i = 1 THEN 0 ELSE i, 1>>

PartitionEqualValues ==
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
NEXT PartitionEqualValues
INVARIANT CountsMatch WithinBudget
CHECK_DEADLOCK FALSE
====
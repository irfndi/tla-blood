---- MODULE Work ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES size, item, original, proposed

\* Underscore's uniq made a quadratic number of comparisons
\* Count membership operations.

Original(n) == n * n
Proposed(n) == 3 * n

THEOREM LessWork ==
    \A n \in Nat : n >= 4 => Proposed(n) < Original(n)
    BY DEF Original, Proposed

\* Each row gives the input size, original count and proposed count.
Readings == {
    <<4, 16, 12>>,
    <<5, 25, 15>>,
    <<6, 36, 18>>,
    <<7, 49, 21>>,
    <<8, 64, 24>>,
    <<9, 81, 27>>,
    <<10, 100, 30>>,
    <<12, 144, 36>>,
    <<16, 256, 48>>,
    <<24, 576, 72>>,
    <<32, 1024, 96>>,
    <<48, 2304, 144>>,
    <<64, 4096, 192>>
}

Init ==
    /\ size \in {r[1] : r \in Readings}
    /\ item = 0
    /\ original = 0
    /\ proposed = 0

PerItem(n, i) == <<(i - 1) + i, 2 + 1>>

DeduplicateId ==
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
NEXT DeduplicateId
INVARIANT CountsMatch WithinBudget
CHECK_DEADLOCK FALSE
====
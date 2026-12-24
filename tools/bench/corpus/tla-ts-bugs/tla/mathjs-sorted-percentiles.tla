---- MODULE Work ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES size, item, original, proposed

\* math.js flattened a sorted sample again for each requested quantile
\* Count sample entries copied by `flatten`.

Original(n) == n * n
Proposed(n) == n

THEOREM LessWork ==
    \A n \in Nat : n >= 2 => Proposed(n) < Original(n)
    BY DEF Original, Proposed

\* Each row gives the input size, original count and proposed count.
Readings == {
    <<4, 16, 4>>,
    <<5, 25, 5>>,
    <<6, 36, 6>>,
    <<7, 49, 7>>,
    <<8, 64, 8>>,
    <<9, 81, 9>>,
    <<10, 100, 10>>,
    <<12, 144, 12>>,
    <<16, 256, 16>>,
    <<24, 576, 24>>,
    <<32, 1024, 32>>,
    <<48, 2304, 48>>,
    <<64, 4096, 64>>
}

Init ==
    /\ size \in {r[1] : r \in Readings}
    /\ item = 0
    /\ original = 0
    /\ proposed = size

PerItem(n, i) == <<n, 0>>

GetQuantile ==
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
NEXT GetQuantile
INVARIANT CountsMatch WithinBudget
CHECK_DEADLOCK FALSE
====
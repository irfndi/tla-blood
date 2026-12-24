---- MODULE Work ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES size, item, original, proposed

\* Remeda scanned an array for every integer in a set comparison
\* Count candidate comparisons or membership tests.

Original(n) == (n * (n + 1)) \div 2
Proposed(n) == n

THEOREM LessWork ==
    \A n \in Nat : n >= 2 => Proposed(n) < Original(n)
    BY DEF Original, Proposed

\* Each row gives the input size, original count and proposed count.
Readings == {
    <<4, 10, 4>>,
    <<5, 15, 5>>,
    <<6, 21, 6>>,
    <<7, 28, 7>>,
    <<8, 36, 8>>,
    <<9, 45, 9>>,
    <<10, 55, 10>>,
    <<12, 78, 12>>,
    <<16, 136, 16>>,
    <<24, 300, 24>>,
    <<32, 528, 32>>,
    <<48, 1176, 48>>,
    <<64, 2080, 64>>
}

Init ==
    /\ size \in {r[1] : r \in Readings}
    /\ item = 0
    /\ original = 0
    /\ proposed = 0

PerItem(n, i) == <<n - i + 1, 1>>

MatchInteger ==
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
NEXT MatchInteger
INVARIANT CountsMatch WithinBudget
CHECK_DEADLOCK FALSE
====
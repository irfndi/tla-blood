---- MODULE Work ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES size, item, original, proposed

\* jStat copied both row lists for every multiplication in matrixmult
\* Count operand conversions.

Original(n) == 2 * n * n
Proposed(n) == 2

THEOREM LessWork ==
    \A n \in Nat : n >= 2 => Proposed(n) < Original(n)
    BY DEF Original, Proposed

\* Each row gives the input size, original count and proposed count.
Readings == {
    <<4, 32, 2>>,
    <<5, 50, 2>>,
    <<6, 72, 2>>,
    <<7, 98, 2>>,
    <<8, 128, 2>>,
    <<9, 162, 2>>,
    <<10, 200, 2>>,
    <<12, 288, 2>>,
    <<16, 512, 2>>,
    <<24, 1152, 2>>,
    <<32, 2048, 2>>,
    <<48, 4608, 2>>,
    <<64, 8192, 2>>
}

Init ==
    /\ size \in {r[1] : r \in Readings}
    /\ item = 0
    /\ original = 0
    /\ proposed = 2

PerItem(n, i) == <<2 * n, 0>>

MultiplyRow ==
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
NEXT MultiplyRow
INVARIANT CountsMatch WithinBudget
CHECK_DEADLOCK FALSE
====
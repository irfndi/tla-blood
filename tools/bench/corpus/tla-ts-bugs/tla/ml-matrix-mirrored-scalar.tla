---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* Scalar multiplication scaled off-diagonal entries twice
\* Each position holds the result of run(n) for that input.
Original == <<9, 18, 27, 36, 45, 54, 63, 72>>
Proposed == <<3, 6, 9, 12, 15, 18, 21, 24>>
Expected(n) == 3 * n

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

ScaleSymmetricPair ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT ScaleSymmetricPair
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
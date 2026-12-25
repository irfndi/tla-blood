---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* Adding a constant to one series erased a perfect correlation
\* Each position holds the result of run(n) for that input.
Original == <<0, 0, 0, 0, 0, 0, 0, 0>>
Proposed == <<1, 1, 1, 1, 1, 1, 1, 1>>
Expected(n) == 1

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

CorrelateOffsetSeries ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT CorrelateOffsetSeries
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
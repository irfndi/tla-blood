---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* A ratio close to one converted to NaN
\* Each position holds the result of run(n) for that input.
Original == <<1, 1, 1, 1, 1, 1, 1, 0>>
Proposed == <<1, 1, 1, 1, 1, 1, 1, 1>>
Expected(n) == 1

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

ConvertRatio ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT ConvertRatio
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
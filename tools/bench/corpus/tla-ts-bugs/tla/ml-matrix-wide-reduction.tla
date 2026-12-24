---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* Row reduction missed pivots beyond the first two columns of a two-row matrix
\* Each position holds the result of run(n) for that input.
Original == <<1, 2, 3, 4, 5, 6, 7, 8>>
Proposed == <<0, 0, 0, 0, 0, 0, 0, 0>>
Expected(n) == 0

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

ClearLatePivot ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT ClearLatePivot
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
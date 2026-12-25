---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* An exact search for strasse highlighted past the end of Straße
\* Each position holds the result of run(n) for that input.
Original == <<6, 13, 20, 27, 34, 41, 48, 55>>
Proposed == <<5, 11, 17, 23, 29, 35, 41, 47>>
Expected(n) == 6 * n - 1

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

HighlightOriginalText ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT HighlightOriginalText
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
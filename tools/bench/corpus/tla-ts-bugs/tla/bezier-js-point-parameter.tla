---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* Looking up an exact point on a curve threw a ReferenceError
\* Each position holds the result of run(n) for that input.
Original == <<-1, -1, -1, -1, -1, -1, -1, -1>>
Proposed == <<10, 20, 30, 40, 50, 60, 70, 80>>
Expected(n) == 10 * n

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

LocateCurvePoint ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT LocateCurvePoint
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
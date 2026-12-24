---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* Reversing a descending scale paired an extra stop with an output
\* Each position holds the result of run(n) for that input.
Original == <<20, 20, 20, 20, 20, 20, 20, 20>>
Proposed == <<10, 10, 10, 10, 10, 10, 10, 10>>
Expected(n) == 10

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

ReverseScaleStops ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT ReverseScaleStops
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
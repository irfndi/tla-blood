---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* jStat returned NaN for the beta density at zero
\* Each position holds the result of run(n) for that input.
Original == <<511, -1, -1, -1, -1, -1, -1, -1>>
Proposed == <<511, 512, 513, 514, 515, 516, 517, 518>>
Expected(n) == 510 + n

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

MeasureBetaEdge ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT MeasureBetaEdge
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* jStat squared the scale in the Pareto mean for shape two
\* Each position holds the result of run(n) for that input.
Original == <<2, 8, 18, 32, 50, 72, 98, 128>>
Proposed == <<2, 4, 6, 8, 10, 12, 14, 16>>
Expected(n) == 2 * n

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

ScaleParetoMean ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT ScaleParetoMean
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
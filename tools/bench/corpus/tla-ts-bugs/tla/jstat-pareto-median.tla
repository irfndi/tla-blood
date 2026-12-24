---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* jStat placed the Pareto median above the 87th percentile for shape two
\* Each position holds the result of run(n) for that input.
Original == <<875, 875, 875, 875, 875, 875, 875, 875>>
Proposed == <<500, 500, 500, 500, 500, 500, 500, 500>>
Expected(n) == 500

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

FindParetoMedian ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT FindParetoMedian
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
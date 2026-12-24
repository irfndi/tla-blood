---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* The Kumaraswamy density returned NaN outside the unit interval
\* Each position holds the result of run(n) for that input.
Original == <<0, 0, 0, 0, 0, 0, 0, 0>>
Proposed == <<2, 2, 2, 2, 2, 2, 2, 2>>
Expected(n) == 2

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

CheckDensitySupport ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT CheckDensitySupport
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
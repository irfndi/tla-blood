---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* Curvature became NaN when a planar curve gained a z coordinate
\* Each position holds the result of run(n) for that input.
Original == <<-1, -1, -1, -1, -1, -1, -1, -1>>
Proposed == <<2, 2, 2, 2, 2, 2, 2, 2>>
Expected(n) == 2

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

ComputeSpatialCurvature ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT ComputeSpatialCurvature
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
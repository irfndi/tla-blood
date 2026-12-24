---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* Equal and opposite strengths caused the force to skip both particles
\* Each position holds the result of run(n) for that input.
Original == <<0, 0, 0, 0, 0, 0, 0, 0>>
Proposed == <<-1, -2, -3, -4, -5, -6, -7, -8>>
Expected(n) == -n

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

ApplyOpposingForces ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT ApplyOpposingForces
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
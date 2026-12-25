---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* Luxon kept a 365-day year after switching to long-term conversion
\* Each position holds the result of run(n) for that input.
Original == <<146000, 292000, 438000, 584000, 730000, 876000, 1022000, 1168000>>
Proposed == <<146097, 292194, 438291, 584388, 730485, 876582, 1022679, 1168776>>
Expected(n) == 146097 * n

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

ChangeConversion ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT ChangeConversion
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
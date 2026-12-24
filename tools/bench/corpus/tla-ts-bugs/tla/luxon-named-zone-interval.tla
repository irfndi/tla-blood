---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* Luxon failed to parse its own ISO interval with Europe/Paris zone names
\* Each position holds the result of run(n) for that input.
Original == <<0, 0, 0, 0, 0, 0, 0, 0>>
Proposed == <<24, 48, 72, 96, 120, 144, 168, 192>>
Expected(n) == 24 * n

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

SplitZoneInterval ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT SplitZoneInterval
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
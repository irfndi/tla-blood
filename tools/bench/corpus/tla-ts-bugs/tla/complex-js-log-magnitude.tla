---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* The real part of a complex logarithm overflowed at 1e200
\* Each position holds the result of run(n) for that input.
Original == <<32, 64, 96, 128, 0, 0, 0, 0>>
Proposed == <<32, 64, 96, 128, 160, 192, 224, 256>>
Expected(n) == 32 * n

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

TakeLogarithm ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT TakeLogarithm
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
---- MODULE Result ----
EXTENDS Integers
CONSTANT UsePatch
VARIABLES input, actual, expected

\* Radash reinserted a placeholder when a template value contained $&
\* Each position holds the result of run(n) for that input.
Original == <<9, 18, 27, 36, 45, 54, 63, 72>>
Proposed == <<2, 4, 6, 8, 10, 12, 14, 16>>
Expected(n) == 2 * n

THEOREM Correct ==
    \A n \in 1..8 : Proposed[n] = Expected(n)
    BY DEF Proposed, Expected

Init ==
    /\ input = 0
    /\ actual = 0
    /\ expected = 0

SubstituteLiteral ==
    /\ input = 0
    /\ input' \in 1..8
    /\ actual' = (IF UsePatch THEN Proposed[input'] ELSE Original[input'])
    /\ expected' = Expected(input')

ResultMatches == input > 0 => actual = expected
====

---- CONFIG Result ----
CONSTANT UsePatch = FALSE
INIT Init
NEXT SubstituteLiteral
INVARIANT ResultMatches
CHECK_DEADLOCK FALSE
====
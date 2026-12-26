---- MODULE LetBoundIndex ----
EXTENDS Naturals, Sequences

VARIABLES entries

vars == <<entries>>

Init == entries = <<<<TRUE, "posConfirmed", "posConfirmed", 128>>>>

Next == UNCHANGED vars

Spec == Init /\ [][Next]_vars

\* A LET-bound value local must support tuple indexing inside the pure
\* invariant evaluator (it is stored as an operator-local expression).
LETIndexedRecord ==
  \A i \in DOMAIN entries:
    LET e == entries[i]
        cp == e[1]
        j1 == e[2]
        j2 == e[3]
        realized == e[4]
    IN (LET pair == <<cp, j1>> IN
          pair[1] = cp /\ pair[2] = j1 /\ realized = 128 /\ j2 = "posConfirmed")

====

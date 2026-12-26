---- MODULE OutcomeLimit ----
EXTENDS Integers

VARIABLE x, y

Init == x \in 1..500 /\ y \in 1..500
Next == UNCHANGED <<x, y>>

====

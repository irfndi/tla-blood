---- MODULE OutcomeLimit ----
EXTENDS Integers

VARIABLE x, y

Init == x \in 1..800 /\ y \in 1..800
Next == UNCHANGED <<x, y>>

====

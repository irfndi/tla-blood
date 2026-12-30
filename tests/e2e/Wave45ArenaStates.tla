---- MODULE Wave45ArenaStates ----
EXTENDS Naturals, Sequences
VARIABLES x, z, hist, m
Init == /\ x = 0
        /\ z = [i \in 1..3 |-> i * 10]
        /\ hist = <<>>
        /\ m = [i \in 1..2 |-> i]
Next == /\ x < 3
        /\ x' = x + 1
        /\ hist' = Append(hist, x')
        /\ m' = [m EXCEPT ![1] = x']
        /\ UNCHANGED z
Inv == x <= 4
Bounded == x <= 2
====

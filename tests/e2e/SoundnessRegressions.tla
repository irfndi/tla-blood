---- MODULE SoundnessRegressions ----
EXTENDS Integers, Sequences, FiniteSets

VARIABLES x, n

F == [i \in {} |-> 0]
G == [i \in 1..2 |-> i]

Init == x = 0 /\ n = (-1) % 3

Next == \/ x < 2 /\ x' = x + 1 /\ UNCHANGED n
        \/ LET Q == /\ x = 2
                    /\ x' = 3
                    /\ UNCHANGED n
           IN Q

Inv == /\ n = 2
       /\ x <= 3
       /\ \A a, b \in {0, 1} : ~ /\ a = 1 /\ b = 2
       /\ [F EXCEPT ![7] = 5] = F
       /\ F = <<>>
       /\ G = <<1, 2>>
===============================================================

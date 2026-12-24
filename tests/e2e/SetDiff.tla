---- MODULE SetDiff ----
EXTENDS Naturals

S == 0..4

VARIABLES picked, cursor

Init == picked = S /\ cursor = 0

Next == /\ cursor < 4
        /\ cursor' = cursor + 1
        /\ picked' = picked \ {cursor}

Spec == Init /\ [][Next]_<<picked, cursor>>

Inv == /\ cursor \in 0..4
       /\ picked \subseteq S
       /\ picked \cup (0..cursor-1) = S
       /\ cursor \notin picked => cursor = 4
       /\ (<<1>> \o <<2, 3>>) = <<1, 2, 3>>
====

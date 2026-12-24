---- MODULE Counter ----
EXTENDS Naturals
VARIABLES n, steps

Init == n = 0 /\ steps = 0

Inc == /\ n < 4
       /\ n' = n + 1
       /\ steps' = (IF steps < 5 THEN steps + 1 ELSE 0)

Reset == /\ n = 4
         /\ n' = 0
         /\ UNCHANGED steps

Next == Inc \/ Reset

TypeOK == /\ n \in 0..4
          /\ steps \in 0..5

NeverFour == n /= 4
====

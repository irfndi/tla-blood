---- MODULE UseInstance ----
EXTENDS Naturals
VARIABLES x, y
H == INSTANCE CounterLib WITH Step <- 2, c <- y
Init == x = 0 /\ H!CInit
Next == \/ (x < 2 /\ x' = x + 1 /\ UNCHANGED y)
        \/ (H!CNext /\ UNCHANGED x)
Inv == x <= 2 /\ y <= 4
Spec == Init /\ [][Next]_<<x, y>>
====

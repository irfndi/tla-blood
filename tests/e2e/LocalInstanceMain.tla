---- MODULE LocalInstanceMain ----
EXTENDS Naturals, LocalInstanceSibling, LocalInstanceHidden

VARIABLE x

Init == x = 0
Next == x < 2 /\ x' = x + 1

Check == Increment(2) = 3 /\ Hundred = 100
====

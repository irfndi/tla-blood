---- MODULE Wave12SingleOutcome ----
EXTENDS Naturals
VARIABLES x, y
Init == x = 0 /\ y = 0
Next ==
  /\ x < 2
  /\ y < 2
  /\ ( \/ (x' = x + 1) /\ (y' = y)
       \/ (x' = x) /\ (y' = y + 1) )
Inv == x <= 2 /\ y <= 2
====

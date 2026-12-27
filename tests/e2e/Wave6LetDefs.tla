---- MODULE Wave6LetDefs ----
EXTENDS Naturals
VARIABLE x
a == 5
Init == x = 0
Next ==
  /\ x < 3
  /\ LET k == x + 1
         unused == 1 \div (x - 99)
         a == k + k
     IN x' = a
====

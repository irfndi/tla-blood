---- MODULE LetIn ----
EXTENDS Naturals

VARIABLES x, y

Init == x = 0 /\ y = 0

Step ==
  LET delta == IF x < 2 THEN 1 ELSE 2
      inc(v) == v + delta
      next == inc(x)
  IN /\ x < 4
     /\ x' = next
     /\ y' = IF delta = 1 THEN y + 1 ELSE y

Next == Step

Spec == Init /\ [][Next]_<<x, y>>

Inv == y <= 3
====

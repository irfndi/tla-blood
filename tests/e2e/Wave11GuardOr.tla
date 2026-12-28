---- MODULE Wave11GuardOr ----
EXTENDS Naturals
VARIABLE x, pc
Init ==
  /\ x = 0
  /\ pc = [i \in 1..1 |-> 0]
Next ==
  /\ x < 3
  /\ GuardedTrue(1)
  /\ (\/ GuardedFalse(1) \/ x = 0)
  /\ x' = x + 1
GuardedTrue(t) ==
  /\ pc[t] = 0
  /\ TRUE
GuardedFalse(t) ==
  /\ pc[t] = 99
  /\ TRUE
Inv == x <= 3
====

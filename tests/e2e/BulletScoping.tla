---- MODULE BulletScoping ----
EXTENDS Naturals

CONSTANTS Cap

Pools == 1..2

VARIABLES cycle, count, sum

Init ==
  /\ cycle = 0
  /\ count = [p \in Pools |-> 0]
  /\ sum = 0

Tick ==
  /\ cycle < 1
  /\ cycle' = cycle + 1
  /\ UNCHANGED <<count, sum>>

Attempt(p, d) ==
  LET allowed == count[p] < Cap
  IN /\ IF allowed
        THEN /\ count' = [count EXCEPT ![p] = count[p] + 1]
             /\ sum' = sum + d
        ELSE /\ count' = count
             /\ sum' = sum
     /\ UNCHANGED cycle

Next ==
  \/ \E p \in Pools, d \in {10, 20}: Attempt(p, d)
  \/ Tick

Spec == Init /\ [][Next]_<<cycle, count, sum>>

Safe == \A p \in Pools: count[p] <= Cap
====

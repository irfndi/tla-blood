---- MODULE ArrowBullets ----
EXTENDS Naturals

VARIABLES a, b, c

Init ==
  /\ a \in BOOLEAN
  /\ b \in BOOLEAN
  /\ c = 0

Next == UNCHANGED <<a, b, c>>

Spec == Init /\ [][Next]_<<a, b, c>>

ListImplication ==
  /\ a = TRUE
  /\ b = TRUE
  => c = 0

SameLineItem ==
  /\ c = 0 => c = 0
  /\ a = TRUE \/ a = FALSE

Inv == ListImplication /\ SameLineItem
====

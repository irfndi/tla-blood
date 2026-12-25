---- MODULE TlcLevelPrimed ----
EXTENDS Integers, TLC
VARIABLES x, z
Init == x = 0 /\ z = TLCGet("level")
Next ==
   /\ TLCGet("level") > 0
   /\ TLCGet("level") + 1 = TLCGet("level")'
   /\ x < 3
   /\ x' = x + 1
   /\ z' = TLCGet("level")'
Spec == Init /\ [][Next]_<<x, z>>
Inv == x + 1 = TLCGet("level") /\ (x > 0 => z = TLCGet("level"))
====

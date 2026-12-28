---- MODULE Wave19LetTlc ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == x < 3 /\ x' = x + 1
Spec == Init /\ [][Next]_x
Stop == LET T == INSTANCE TLC IN T!TLCSet("exit", T!TLCGet("distinct") > 1)
====

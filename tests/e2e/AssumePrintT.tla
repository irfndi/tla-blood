---- MODULE AssumePrintT ----
ASSUME LET T == INSTANCE TLC IN T!PrintT("assume-printt")
VARIABLES x

Init == x = 0
Next == x' = 1

Spec == Init /\ [][Next]_x
====

---- MODULE AssumePrintTFalse ----
ASSUME LET T == INSTANCE TLC IN T!PrintT("before-false") /\ 1 = 2
VARIABLES x

Init == x = 0
Next == x' = 1

Spec == Init /\ [][Next]_x
====

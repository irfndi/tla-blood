---- MODULE AssumeRuntimeBuiltin ----
EXTENDS Naturals, TLC

ASSUME TLCGetAndSet(7, +, 2, 40) = 40 /\ TLCGet(7) = 42
ASSUME Print("checking", 1) = TRUE

VARIABLE x

Init == x = 0
Next == x' = x
====

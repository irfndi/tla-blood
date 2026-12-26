---- MODULE AssumeRuntimeBuiltin ----
EXTENDS Naturals, TLC, TLCExt

ASSUME TLCGetAndSet(7, +, 2, 40) = 40 /\ TLCGet(7) = 42
ASSUME Print("checking", 1) = 1

VARIABLE x

Init == x = 0
Next == x' = x
====

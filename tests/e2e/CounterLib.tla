---- MODULE CounterLib ----
EXTENDS Naturals
CONSTANT Step
VARIABLES c
CInit == c = 0
CNext == c < 4 /\ c' = c + Step
CInv == c <= 4
====

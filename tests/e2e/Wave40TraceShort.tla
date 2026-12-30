---- MODULE Wave40TraceShort ----
EXTENDS Naturals, Sequences, TLCExt
VARIABLE x
Init == x = 0
Next == x < 3 /\ x' = x + 1
Short == Len(Trace) < 3
====

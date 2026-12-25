---- MODULE TraceInNext ----
EXTENDS Naturals, Sequences, TLCExt
VARIABLES x, y
Init == x = 0 /\ y = 0
Next == /\ x < 3
        /\ \/ x' = x + 1 /\ y' = Len(Trace)
           \/ x' = x + 2 /\ y' = y
Inv == /\ Trace[1] = [x |-> 0, y |-> 0]
       /\ Trace[Len(Trace)] = [x |-> x, y |-> y]
       /\ y < Len(Trace)
====

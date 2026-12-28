---- MODULE Wave19ReduceInst ----
EXTENDS Integers
VARIABLE pending
B == INSTANCE Wave19ReduceBase
Init == pending = [i \in 0..1 |-> i]
Next == UNCHANGED pending
Spec == Init /\ [][Next]_pending
Inv == B!f(pending) = 1
====

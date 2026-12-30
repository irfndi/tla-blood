---- MODULE Wave37OverrideModel ----
EXTENDS Integers, Sequences, TLCExt
VARIABLE x
CONSTANT M
Init == x = 0
Next == UNCHANGED x
Spec == Init /\ [][Next]_x
Inv == Nat # M /\ M \notin {Nat} /\ STRING # M /\ (Nat \notin {M})
====

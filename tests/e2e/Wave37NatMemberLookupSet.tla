---- MODULE Wave37NatMemberLookupSet ----
EXTENDS Integers, Sequences, FiniteSets
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Spec == Init /\ [][Next]_x
Inv == [e \in {Nat, {1}} |-> TRUE][{1}]
====

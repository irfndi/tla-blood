---- MODULE Wave37NatMember ----
EXTENDS Naturals, Sequences
VARIABLE x
Init == x = {0}
Next == UNCHANGED x
Spec == Init /\ [][Next]_x
Inv == x \in {Nat, {0}}
====

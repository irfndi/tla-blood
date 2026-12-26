---- MODULE SeqMembership ----
EXTENDS Naturals, Sequences
VARIABLE x

Init == x = <<1, 2>>
Next == x' = x

Spec == Init /\ [][Next]_x
Inv == /\ x \in Seq({1, 2, 3})
       /\ <<1, 2>> \in Seq({1, 2, 3})
       /\ <<1, 4>> \notin Seq({1, 2, 3})
       /\ x \notin Seq({2, 3})
       /\ x \in Seq(Nat)
       /\ Len(x) = 2
====

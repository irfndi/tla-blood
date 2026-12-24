---- MODULE SequenceOps ----
EXTENDS Naturals, Sequences
VARIABLE x
F == [i \in 1..3 |-> i * i]
Init == x = 0 /\ Len(F) = 3 /\ Head("ab") = "a" /\ Tail("ab") = "b" /\ ("a" \o "b") = "ab" /\ SubSeq("abcd", 2, 3) = "bc" /\ Append(F, 16)[4] = 16
Next == UNCHANGED x
Inv == x = 0
====

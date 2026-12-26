---- MODULE SeqOverride ----
EXTENDS Naturals, Sequences, FiniteSets
CONSTANT Seq(_)
CONSTANT S
VARIABLE s

AllSeqs(T) == UNION { [1 .. n -> T] : n \in 0 .. 2 }

Init == s \in Seq(S)
Next == s' = s

Spec == Init /\ [][Next]_s
====

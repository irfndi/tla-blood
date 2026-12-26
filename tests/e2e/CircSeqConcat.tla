---- MODULE CircSeqConcat ----
EXTENDS Naturals, Sequences
VARIABLE s
Init == s = <<1>>
Next == Len(s) < 2 /\ \E sq \in {<<2>>, <<3>>} : s' = s \circ sq
====

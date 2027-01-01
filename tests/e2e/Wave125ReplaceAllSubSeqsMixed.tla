---- MODULE Wave125ReplaceAllSubSeqsMixed ----
EXTENDS Sequences, SequencesExt, TLC, Naturals
VARIABLE x
Init == x = 0
Next == x' = x
Inv == ReplaceAllSubSeqs("hit", <<1>>, <<1>>) = "hit"
====

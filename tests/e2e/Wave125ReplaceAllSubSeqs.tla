---- MODULE Wave125ReplaceAllSubSeqs ----
EXTENDS Sequences, SequencesExt, TLC, Naturals
VARIABLE x
Init == x = 0
Next == x' = x
Inv ==
  /\ ReplaceAllSubSeqs("x", "", "ab") = "xaxb"
  /\ ReplaceAllSubSeqs("", "", "a") = "a"
  /\ ReplaceAllSubSeqs("aa", "a", "aaa") = "aaaaaa"
  /\ ReplaceAllSubSeqs(<<2>>, <<>>, <<1, 3>>) = <<2, 1, 2, 3>>
  /\ ReplaceAllSubSeqs(<<4>>, <<>>, <<>>) = <<4>>
====

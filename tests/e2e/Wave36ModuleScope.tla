---- MODULE Wave36ModuleScope ----
EXTENDS Wave36OvrBase
B == INSTANCE Wave36OvrBase
ASSUME <<Lim, Twice, B!Lim, B!Twice>> = <<40, 80, 40, 80>>
Spec == Init /\ [][B!Next]_x
====

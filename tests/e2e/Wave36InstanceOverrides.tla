---- MODULE Wave36InstanceOverrides ----
EXTENDS Naturals
VARIABLE x
INSTANCE Wave36OvrBase WITH N <- 5
B == INSTANCE Wave36OvrBase WITH N <- 5
MyOk(v) == v < 2
ASSUME <<Lim, Twice, B!Lim, B!Twice>> = <<7, 6, 3, 6>>
ASSUME <<Ok(3), B!Ok(3)>> = <<FALSE, TRUE>>
Spec == Init /\ [][Next]_x
====

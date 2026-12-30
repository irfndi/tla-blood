---- MODULE Wave37CfgSeqOverride ----
EXTENDS TLC, Naturals, Sequences
VARIABLE x
CONSTANT P(_,_), _++_ , Plus(_, _), PLen(_)
PlusPlus(a, b) == <<a, b>>
PRep(a, b) == {a, b}
MCSeq(a) == {a}
Init == /\ x = 1
        /\ IF P(2, x+3) = {2, 4} THEN Print("1", TRUE) ELSE Assert(FALSE, "1")
        /\ IF (2 ++ (x+3)) = <<2, 4>> THEN Print("2", TRUE) ELSE Assert(FALSE, "2")
        /\ IF PLen(<<1, 2, 3>>) = 3 THEN Print("3", TRUE) ELSE Assert(FALSE, "3")
        /\ IF Plus(2, x+3) = 6 THEN Print("4", TRUE) ELSE Assert(FALSE, "4")
        /\ IF Seq(22) = {22} THEN Print("5", TRUE) ELSE Assert(FALSE, "5")
Next == UNCHANGED x
Inv == TRUE
====

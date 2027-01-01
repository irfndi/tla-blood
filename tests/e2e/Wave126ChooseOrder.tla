---- MODULE Wave126ChooseOrder ----
EXTENDS Naturals
CONSTANT Nil
VARIABLE acked
Values == {1, 2}
First == CHOOSE value \in {acked[1], acked[2]} : TRUE
Init == acked = [v \in Values |-> IF v = 1 THEN Nil ELSE FALSE]
Next == UNCHANGED acked
Inv == First = Nil
====

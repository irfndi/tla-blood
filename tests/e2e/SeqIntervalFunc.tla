---- MODULE SeqIntervalFunc ----
EXTENDS Naturals, Sequences
VARIABLE x
f == [j \in 1..2 |-> j]
g == [j \in {"a", "b"} |-> 0]
Init == x = 0
Next == UNCHANGED x
Inv == /\ f \in Seq(Nat)
       /\ Len(f) = 2
       /\ f = <<1, 2>>
       /\ {f, <<0, 0>>, [k \in {1, 2} |-> 0]} \subseteq Seq(Nat)
       /\ [g EXCEPT !.a = 3, !["c"] = 9] = [a |-> 3, b |-> 0]
====

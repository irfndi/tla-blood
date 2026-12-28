---- MODULE Wave22LookupEquality ----
EXTENDS Integers

VARIABLES x

Nodes == 1..8
Keys == 1..4

G(a) == a * 10
Arity(a) == a + 1
Combine(a, b) == a + b

EqTests ==
  /\ {1, 2, 3} = {3, 2, 1}
  /\ {1, 2} /= {1, 2, 3}
  /\ <<1, 2>> = [i \in 1..2 |-> i]
  /\ {[a |-> 1], [a |-> 2]} = {[a |-> 2], [a |-> 1]}
  /\ {"a", "b"} = {"b", "a"}
  /\ {"a", "b"} /= {"a", "c"}
  /\ ([n \in Nodes |-> IF n <= 4 THEN {n} ELSE {}] \in [Nodes -> SUBSET Keys])
  /\ ~([n \in Nodes |-> IF n <= 4 THEN {n} ELSE {5}] \in [Nodes -> SUBSET Keys])
  /\ ~([n \in Nodes |-> {n}] \in [Nodes -> SUBSET (1..3)])
  /\ ([n \in 1..32 |-> n] \in [1..32 -> 1..40])
  /\ ~([n \in 1..32 |-> n] \in [1..32 -> 1..31])
  /\ ~([n \in 1..32 |-> n] \in [1..32 -> 1..31 \union {33}])

LookupTests ==
  /\ G(3) = 30
  /\ Arity(4) = 5
  /\ Combine(4, 5) = 9
  /\ LET LocalG(a) == a + 2 IN LocalG(3) = 5
  /\ LET LocalCombine(a, b) == a * b IN LocalCombine(2, 3) = 6
  /\ LET LocalG(a) == a + 4 IN LocalG(4) + G(2) = 28

OKInv ==
  /\ EqTests
  /\ LookupTests

Init == x \in 0..1
Next == x' = 1 - x
Spec == Init /\ [][Next]_x
====

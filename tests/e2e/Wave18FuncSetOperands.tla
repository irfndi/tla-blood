---- MODULE Wave18FuncSetOperands ----
EXTENDS Naturals

VARIABLE x

Init == x = 0
Next == x' = 0
Spec == Init /\ [][Next]_x

Inv ==
  /\ [s \in SUBSET {1, 2} |-> 1] \in [SUBSET {1, 2} -> 0..2]
  /\ [k \in {<<1, 3>>, <<2, 3>>} |-> IF k = <<1, 3>> THEN 4 ELSE 5] \in [{1, 2} \X {3} -> {4} \union {5}]
  /\ [n \in {1} |-> TRUE] \in [{1, 2} \intersect {1} -> {TRUE}]
  /\ [n \in {1} |-> TRUE] \in [{1, 2} \ {2} -> {TRUE} \ {FALSE}]
  /\ [s \in SUBSET {1, 2} |-> 1] \notin [SUBSET {1, 2} -> {0}]
  /\ [s \in SUBSET {1, 2} |-> 3] \notin [SUBSET {1, 2} -> 0..2]

====

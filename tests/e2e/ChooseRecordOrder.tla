---- MODULE ChooseRecordOrder ----
EXTENDS Naturals, Sequences, FiniteSets
VARIABLE x
Pool == {[s |-> {2, 3}, k |-> 1], [s |-> {1, 4}, k |-> 1], [s |-> {1, 2, 3}, k |-> 0], [s |-> {4}, k |-> 1]}
Pair == CHOOSE s \in SUBSET {1, 2, 3, 4} : Cardinality(s) = 2 /\ 4 \in s
Init == x = 0
Next == UNCHANGED x
Inv == /\ (CHOOSE r \in Pool : TRUE) = [s |-> {4}, k |-> 1]
       /\ Pair = {1, 4}
====

---- MODULE Wave52RecordSetSymbolic ----
EXTENDS Naturals
VARIABLES r
Init == r = [a |-> [i \in 0..4 |-> 0], b |-> {0}]
Next == UNCHANGED r
Inv == r \in [a: UNION {[0..4 -> {0, 1, 2, 3}]}, b: SUBSET({0, 1, 2, 3})]
====

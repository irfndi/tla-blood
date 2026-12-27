---- MODULE DomainSetMembership ----
EXTENDS Integers, Sequences
Inits == [cached |-> [hashed |-> TRUE], cold |-> [hashed |-> TRUE]]
Recs == {[v |-> 1, type |-> "t"], [type |-> "u", v |-> 2]}
Large == [1..20 -> {1, 2}]
Funcs == UNION {[1..n -> {1, 2}] : n \in 0..2}
VARIABLE x
Init == x \in 1..2
Next == x' = 3 - x
Inv == /\ "cached" \in DOMAIN Inits
       /\ {"cached"} \subseteq DOMAIN Inits
       /\ [type |-> "t", v |-> 1] \in Recs
       /\ <<1>> \in Funcs
       /\ <<1>> \in [1..1 -> {1, 2}]
       /\ [i \in 1..20 |-> 1] \in Large
       /\ [i \in 1..20 |-> 3] \notin Large
       /\ 5 \in DOMAIN [i \in 1..20 |-> 1]
       /\ DOMAIN [i \in 1..20 |-> 1] = 1..20
====

---- MODULE DomainRecordEq ----
VARIABLES f
Init == f = [a \in {"x"} |-> [term |-> 0, next |-> 0]]
Next == UNCHANGED f
Inv == \A a \in {"x"} : DOMAIN f[a] = {"term", "next"} /\ (DOMAIN f[a] = {"next", "term"})
====

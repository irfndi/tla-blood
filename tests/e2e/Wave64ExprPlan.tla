---- MODULE Wave64ExprPlan ----
EXTENDS Naturals
CONSTANT N
VARIABLES mem, bad
vars == <<mem, bad>>
Init == mem = [i \in 1..N |-> [state |-> "live"]] /\ bad = {}
Next == \E i \in 1..N :
    /\ mem[i].state = "live"
    /\ mem' = [mem EXCEPT ![i] = [state |-> "free"]]
    /\ bad' = bad \cup {i}
Spec == Init /\ [][Next]_vars
Inv ==
    /\ \A i \in 1..N : (i \in bad) => (mem[i].state = "free")
    /\ \A i \in 1..N : (i \notin bad) => (mem[i].state = "live")
    /\ bad \subseteq 1..N
====

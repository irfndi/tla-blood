---- MODULE Wave37CompiledAction ----
EXTENDS Integers
CONSTANTS Tasks, Dents
VARIABLE pc, reg, de, dlock

Init == /\ pc = [t \in Tasks |-> "ld"]
        /\ reg = [t \in Tasks |-> [x |-> "R"]]
        /\ de = [x \in Dents |-> [inl |-> TRUE]]
        /\ dlock = [x \in Dents |-> "none"]

Lookup(t) ==
    LET x == reg[t].x IN
    /\ pc[t] = "ld"
    /\ ~de[x].inl \/ dlock[x] = "none"
    /\ de' = [de EXCEPT ![x].inl = FALSE]
    /\ pc' = [pc EXCEPT ![t] = "done"]
    /\ reg' = reg
    /\ dlock' = dlock

Reset(t) ==
    LET x == reg[t].x IN
    /\ pc[t] = "done"
    /\ ~de[x].inl
    /\ de' = [de EXCEPT ![x].inl = TRUE]
    /\ pc' = [pc EXCEPT ![t] = "ld"]
    /\ reg' = reg
    /\ dlock' = dlock

Step(t) ==
    \/ Lookup(t) \/ Reset(t)

Next == \E t \in Tasks : Step(t)
Spec == Init /\ [][Next]_<<pc, reg, de, dlock>>
Inv == TRUE
====

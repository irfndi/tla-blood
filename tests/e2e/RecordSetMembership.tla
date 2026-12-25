---- MODULE RecordSetMembership ----
EXTENDS Integers, FiniteSets

VARIABLE r

Init == r = [generation |-> 1, members |-> {1, 4}]

Next == r' = [generation |-> 2, members |-> {2}]

TypeOK ==
    /\ r \in [generation: 0..20000, members: SUBSET (1..6)]
    /\ [generation |-> 5, members |-> {1, 3}] \in [generation: 0..20000, members: SUBSET (1..6)]
    /\ [generation |-> 5, members |-> {1, 3}] \in ([generation: 0..30000, members: SUBSET (1..6)] \cup {[generation |-> 0, members |-> {}]})
    /\ [generation |-> 5, members |-> {1, 3}] \in ([generation: 0..20000, members: SUBSET (1..6)] \cap [generation: 0..20000, members: SUBSET (1..6)])
    /\ [generation |-> 5, members |-> {1, 3}] \in ([generation: 0..20000, members: SUBSET (1..6)] \ {[generation |-> 7, members |-> {1}]})
    /\ <<5, {1, 3}>> \in ((0..20000) \X (SUBSET (1..6)))
    /\ <<0, 0>> \in ((0..20000) \X (0..20000))
    /\ {1, 3} \in SUBSET (1..6)
    /\ [generation |-> 20001, members |-> {1}] \notin [generation: 0..20000, members: SUBSET (1..6)]
    /\ [generation |-> 1, members |-> {7}] \notin [generation: 0..20000, members: SUBSET (1..6)]
    /\ [generation |-> 1] \notin [generation: 0..20000, members: SUBSET (1..6)]
    /\ [generation |-> 1, members |-> {1}, extra |-> 0] \notin [generation: 0..20000, members: SUBSET (1..6)]
    /\ [generation |-> -1, members |-> {}] \notin [generation: 0..20000, members: SUBSET (1..6)]
    /\ 20001 \notin 0..20000
    /\ {1, 7} \notin SUBSET (1..6)
    /\ 5 \notin SUBSET (1..6)

BadInv == [generation |-> 20001, members |-> {1}] \in [generation: 0..20000, members: SUBSET (1..6)]
====

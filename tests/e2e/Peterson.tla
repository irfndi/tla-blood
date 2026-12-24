---- MODULE Peterson ----
EXTENDS Naturals
VARIABLES pc, flag, turn

Other(i) == IF i = 1 THEN 2 ELSE 1

Init == /\ pc = [i \in 1..2 |-> "idle"]
        /\ flag = [i \in 1..2 |-> FALSE]
        /\ turn = 1

Enter1(i) == /\ pc[i] = "idle"
             /\ flag' = [flag EXCEPT ![i] = TRUE]
             /\ turn' = Other(i)
             /\ pc' = [pc EXCEPT ![i] = "wait"]

Enter2(i) == /\ pc[i] = "wait"
             /\ ~(flag[Other(i)] /\ turn = Other(i))
             /\ pc' = [pc EXCEPT ![i] = "cs"]
             /\ UNCHANGED flag /\ UNCHANGED turn

Exit(i) == /\ pc[i] = "cs"
           /\ pc' = [pc EXCEPT ![i] = "done"]
           /\ flag' = [flag EXCEPT ![i] = FALSE]
           /\ UNCHANGED turn

Next == \E i \in 1..2 : Enter1(i) \/ Enter2(i) \/ Exit(i)

MutualExclusion == ~(pc[1] = "cs" /\ pc[2] = "cs")

TypeOK == /\ \A i \in 1..2 : pc[i] \in {"idle", "wait", "cs", "done"}
          /\ turn \in 1..2
====

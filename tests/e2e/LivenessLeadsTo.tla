---- MODULE LivenessLeadsTo ----
EXTENDS Naturals
CONSTANT Procs
VARIABLES x, pc
Init == x = 0 /\ pc = [p \in Procs |-> "idle"]
Next == x < 3 /\ x' = x + 1 /\ pc' = pc
Spec == Init /\ [][Next]_x /\ WF_x(Next)
Done == (x = 0) ~> (x = 3)
Bad == (x = 1) ~> (x = 0)
AlwaysLive == []<>(x = 3)
SafeAction == [][x' = x \/ x' = x + 1]_x
BadAction == [][x' # x + 1]_x
Quantified == \A p \in Procs : <>(pc[p] = "idle")
====

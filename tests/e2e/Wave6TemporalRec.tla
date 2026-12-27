---- MODULE Wave6TemporalRec ----
EXTENDS Naturals, Sequences
VARIABLE x, s
RECURSIVE Rep(_, _)
Rep(v, n) == IF n = 0 THEN v ELSE Rep(v \o v, n - 1)
Init == x = 0 /\ s = Rep("a", 12)
Next == x < 2 /\ x' = x + 1 /\ UNCHANGED s
Spec == Init /\ [][Next]_<<x, s>> /\ WF_<<x, s>>(Next)
Prop == <>(x = 2)
====

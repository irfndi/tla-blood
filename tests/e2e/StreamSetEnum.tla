---- MODULE StreamSetEnum ----
EXTENDS Integers, Sequences
VARIABLE x
S == UNION {[1..k -> {1,2,3,4,5}] : k \in 1..6}
Sorted == {ss \in S : \A i, j \in 1..Len(ss) : (i < j) => (ss[i] =< ss[j])}
Init == x \in Sorted
Next == UNCHANGED x
Inv == /\ Len(x) >= 1
       /\ Len(x) <= 6
       /\ \A i, j \in 1..Len(x) : (i < j) => (x[i] =< x[j])
====

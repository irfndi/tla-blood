---- MODULE LetChooseRecur ----
EXTENDS Integers, FiniteSets
VARIABLE s, n
RECURSIVE Sum(_, _)
Sum(f, S) == IF S = {} THEN 0 ELSE LET x == CHOOSE x \in S : TRUE IN f[x] + Sum(f, S \ {x})
Init == s = {} /\ n = 0
Next == /\ \E i \in 1..2 : s' = (IF i \in s THEN s \ {i} ELSE s \cup {i})
        /\ n' = Sum([i \in s' |-> i], s')
Inv == n >= 0 /\ n <= 3
====

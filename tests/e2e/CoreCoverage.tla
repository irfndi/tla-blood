---- MODULE CoreCoverage ----
EXTENDS Naturals, Sequences, FiniteSets
VARIABLES x, s, seq

Pairs == {<<i, j>> : i \in 1..2, j \in 1..2}
UniquePairs == {p \in Pairs : p[1] # p[2]}
Sub == {t \in SUBSET {1, 2, 3} : Cardinality(t) = 1}
Flat == UNION {{1, 2}, {2, 3}}
Recs == [a : {1, 2}, b : {"u"}]
Fns == [1..2 -> {0, 1}]
Pick == CHOOSE f \in Fns : f[1] = 1

SumSeq == FoldSet(LAMBDA e, acc : e + acc, 0, {1, 2, 3})
Evens == SelectSeq(<<1, 2, 3, 4>>, LAMBDA e : e % 2 = 0)
AllSame == \A i, j \in 1..2 : i = j \/ i # j

Init == /\ x = Pick[1]
        /\ s = Flat \cup {4}
        /\ seq = Evens

Next == /\ x < 3
        /\ x' = x + 1
        /\ (x + 1)' = x' + 1
        /\ seq' = Append(seq, x + 1)
        /\ UNCHANGED s

TypeOK == x <= 3 /\ 2 \in s /\ Len(seq) <= 4 /\ SumSeq = 6 /\ Cardinality(UniquePairs) = 2 /\ Cardinality(Sub) = 3 /\ Cardinality(Recs) = 2 /\ Cardinality(Fns) = 4 /\ AllSame

Spec == Init /\ Next
====

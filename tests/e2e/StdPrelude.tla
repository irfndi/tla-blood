---- MODULE StdPrelude ----
EXTENDS Naturals, Sequences, FiniteSets, TLC

RECURSIVE SumSeq(_)
SumSeq(s) == IF Len(s) = 0 THEN 0 ELSE Head(s) + SumSeq(Tail(s))

VARIABLES flag, seqs, fn, total

Init == /\ flag = TRUE
        /\ seqs = Append(<<1>>, 2)
        /\ fn = [i \in 1..2 |-> IF flag THEN 1 ELSE 2]
        /\ total = 0

Next == UNCHANGED <<flag, seqs, fn, total>>

Spec == Init /\ [][Next]_<<flag, seqs, fn, total>>

Inv == /\ flag \in BOOLEAN
       /\ total \in Nat
       /\ (total - 1) \in Int
       /\ Len(seqs) = 2
       /\ Head(seqs) = 1
       /\ Tail(seqs) = <<2>>
       /\ SubSeq(seqs, 1, 1) = <<1>>
       /\ Cardinality({1, 2}) = 2
       /\ DOMAIN fn = 1..2
       /\ fn \in [1..2 -> 1..2]
       /\ SumSeq(<<1, 2, 3>>) = 6
====

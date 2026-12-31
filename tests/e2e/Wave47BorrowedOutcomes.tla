---- MODULE Wave47BorrowedOutcomes ----
EXTENDS Naturals, Sequences
VARIABLES n, rec, tbl, q
Init == /\ n = 0
        /\ rec = [a |-> 0, b |-> 1]
        /\ tbl = [i \in 1..3 |-> i * 2]
        /\ q = <<>>
Next == /\ n < 5
        /\ rec' = [rec EXCEPT !.a = n + 1, !.b = rec.b + n]
        /\ tbl' = [tbl EXCEPT ![2] = tbl[1] + n]
        /\ n' = n + 1
        /\ q' = Append(q, IF tbl[3] = 6 /\ rec.a = n THEN n' ELSE 0)
Inv == n <= 6 /\ tbl[1] = 2 /\ rec.b >= 1 /\ Len(q) <= 5
       /\ (n /= 5 \/ (tbl = <<2, 6, 6>> /\ rec = [a |-> 5, b |-> 11] /\ q = <<1, 2, 3, 4, 5>>))
       /\ {i \in 1..3 : tbl[i] >= 2} = {1, 2, 3}
====

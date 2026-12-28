---- MODULE Wave9CombiChoose ----
EXTENDS Combinatorics
ASSUME \A n \in 0..63:
            /\ choose(n, 0) = 1
            /\ choose(n, n) = 1
            /\ choose(n, 1) = n
====

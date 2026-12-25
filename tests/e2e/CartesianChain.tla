---- MODULE CartesianChain ----
EXTENDS Integers, Sequences
VARIABLE x
Init == x = 0
Next == UNCHANGED x
S == ({1} \X {1, 2}) \X {3}
Inv == /\ <<1, 2, 3>> \in S
       /\ <<1, 2, 3>> \in ({1} \X {1, 2} \X {3})
       /\ <<1, 2, 3, 4>> \in ({1} \X {1, 2} \X {3} \X {4})
       /\ ~(<<<<1, 2>>, 3>> \in ({1, 2} \X {3}) \X {4})
====

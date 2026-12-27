---- MODULE ArenaLeaks ----
EXTENDS Integers, TLC, FiniteSets
VARIABLES x, y, f
Reclike == [a : 1..4, b : 1..4, c : 1..4, d : 1..4, e : 1..4, f : 1..4, g : 1..4, h : 1..4, i : 1..4, j : 1..4, k : 1..4]
Init == /\ x = {<<a, b>> : a \in 1..2, b \in 1..3}
        /\ y = 1
        /\ f = [i \in 1..3 |-> i + 1]
        /\ TLCSet(1, 1..300)
Next == \/ y < 2 /\ y' = y + 1 /\ f' = [i \in 1..3 |-> i + 2] /\ x' = x
        \/ y = 2 /\ y' = 2 /\ f' = f /\ x' = x
Inv == /\ x = {<<1,1>>,<<1,2>>,<<1,3>>,<<2,1>>,<<2,2>>,<<2,3>>}
       /\ \A i \in 1..3 : f[i] = i + y
       /\ TLCGet(1) = 1..300
       /\ Cardinality(TLCGet(1)) = 300
       /\ ~(x = {})
       /\ Reclike = Reclike
====

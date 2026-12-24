---- MODULE TupleBinderConstructs ----
EXTENDS Naturals
VARIABLES x, f
S == {<<1, 2>>, <<2, 1>>}
Init == x = 0 /\ f = [<<a, b>> \in S |-> a * 10 + b]
Next == x' = IF x < 3 THEN x + 1 ELSE x
Filt == {<<a, b>> \in S : a < b} = {<<1, 2>>}
Upd == [f EXCEPT ![1, 2] = 7][<<1, 2>>] = 7
Inv == Filt /\ Upd
====

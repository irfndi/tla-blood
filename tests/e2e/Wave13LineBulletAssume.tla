---- MODULE Wave13LineBulletAssume ----
EXTENDS Naturals
CONSTANT N
ASSUME N = 2
VARIABLE x
Init == x = 0
Next == x' = (x + 1) % N
Spec == /\ Init
        /\ [][Next]_x
        /\ WF_x(Next)
Inv == x \in 0..N
Prop == []<>(x = 0)
====

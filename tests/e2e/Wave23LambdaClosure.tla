---- MODULE Wave23LambdaClosure ----
EXTENDS Naturals, FiniteSets
CONSTANT A
ReduceSet(op(_, _), set, acc) ==
    LET f[s \in SUBSET set] ==
        IF s = {} THEN acc
        ELSE LET x == CHOOSE x \in s: TRUE
             IN op(x, f[s \ {x}])
    IN f[set]
VARIABLE v
Init == v = IF ReduceSet(LAMBDA x, a: [k \in A |-> 1][x] + a, A, 0) = 2 THEN 0 ELSE 1
Next == UNCHANGED v
Spec == Init /\ [][Next]_v
====

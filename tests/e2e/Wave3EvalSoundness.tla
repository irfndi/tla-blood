---- MODULE Wave3EvalSoundness ----
EXTENDS Naturals, FiniteSets, TLC
VARIABLES x, y, c
Fib[n \in Nat] == IF n < 2 THEN n ELSE Fib[n - 1] + Fib[n - 2]
Init == /\ TLCSet(1, TLCGet(1) + 1)
        /\ y = 9
        /\ x = 0
        /\ c = TLCGet(1)
Next == /\ x < 3
        /\ TLCSet(1, TLCGet(1) + 1)
        /\ x' = x + 1
        /\ y' = y
        /\ c' = TLCGet(1)
Inv == /\ ~IsFiniteSet(Nat)
       /\ Fib[6] = 8
       /\ Fib[10] = 55
       /\ c = x + 1
====

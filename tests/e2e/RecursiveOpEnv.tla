---- MODULE RecursiveOpEnv ----
EXTENDS Naturals
VARIABLE x
Fib[n \in Nat] == IF n < 2 THEN n ELSE Fib[n - 1] + Fib[n - 2]
Init == x = 0
Next == x' = 1
Inv == Fib[2] = 1 /\ Fib[3] = 2
====

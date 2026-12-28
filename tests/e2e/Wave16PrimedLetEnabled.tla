---- MODULE Wave16PrimedLetEnabled ----
VARIABLE a
I == INSTANCE Wave16Inner WITH x <- a
Init == a = 0
Next == UNCHANGED a
Inv == ENABLED (I!F \in {0, 1, 2}) /\ ENABLED ((LET y == a' IN y) = 0)
====

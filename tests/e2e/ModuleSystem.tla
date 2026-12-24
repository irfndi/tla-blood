---- MODULE ModuleSystem ----
EXTENDS Naturals, ModMid
CONSTANT Op(_), N
VARIABLE x

---- MODULE Inner ----
EXTENDS Naturals
CONSTANT c
VARIABLE v
Inc == v' = v + c
Read == v + c
====

---- MODULE Leaf ----
EXTENDS Naturals
CONSTANT base
VARIABLE v
I(q) == INSTANCE Inner WITH c <- base + q, v <- v
ReadI(q) == I(q)!Read
StepI(q) == I(q)!Inc
====

Inc1(z) == z + 1
L(q) == INSTANCE Leaf WITH base <- q, v <- x
HO(F(_)) == INSTANCE Leaf WITH base <- F(1), v <- x
LetRead == LET M == INSTANCE Leaf WITH base <- 1, v <- x IN M!ReadI(2)

Init == x = 0
Next == /\ x < N
        /\ L(1)!StepI(2)
Inv == /\ L(1)!ReadI(2) = x + 3
       /\ HO(Inc1)!ReadI(3) = x + 5
       /\ LetRead = x + 3
       /\ Twice = 4
====

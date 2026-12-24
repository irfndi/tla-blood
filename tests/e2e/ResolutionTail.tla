---- MODULE ResolutionTail ----
EXTENDS Naturals, Bags, DyadicRationals, Bitwise
CONSTANT F(_), G(_, _)
VARIABLE y
---- MODULE Inner ----
VARIABLE x
CONSTANT c, Combine(_, _)
Near == \E b \in 0..5 : b = x + c
Named == \E Lambda \in 0..3 : Combine(Lambda, x) = c + 3
Combined == \E i \in 0..3 : Combine(i, x) = c + 3
====
GInst == INSTANCE Inner WITH c <- 2, x <- y, Combine <- LAMBDA a, b : a * b
P(i) == INSTANCE Inner WITH c <- i, x <- y, Combine <- LAMBDA a, b : a + b + i
Init == y = 0
Next == y' = (y + 1) % 3
Spec == Init /\ [][Next]_y
Inv == /\ \A i \in 1..2 : P(i)!Named = P(i)!Combined
       /\ GInst!Near = (y + 2 <= 5)
       /\ F(0) + F(1) = 3
       /\ G(0, "a") = {0}
       /\ Half(One) = Add(Zero, Half(One))
       /\ (\A q \in {1, 2} : lbl(q) :: q <= 2)
       /\ SetToBag({1, 2}) \sqsubseteq SetToBag({1, 2, 3})
       /\ (6 ^^ 3) = 5
====

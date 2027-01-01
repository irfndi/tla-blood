---- MODULE Wave128LetShadow ----
EXTENDS Naturals
RECURSIVE P(_,_)
P(l, h) ==
  LET signedBlock == l[h]
      block == signedBlock.block
  IN IF block.t = "g" THEN block.a ELSE P(l, block.prev)
L == [i \in 1..3 |-> CASE i = 1 -> [block |-> [t |-> "g", a |-> "pub1"]]
                            [] i = 2 -> [block |-> [t |-> "s", prev |-> 1, a |-> 9]]
                            [] OTHER -> [block |-> [t |-> "r", prev |-> 2, a |-> 8]]]
Outer(signedBlock) == P(L, 3)
VARIABLE x
Init == x = 0
Next == x' = x
Inv == Outer(99) = "pub1"
====

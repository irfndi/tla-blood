---- MODULE LetFunctionDefs ----
EXTENDS Naturals, FiniteSets
VARIABLE x

Init ==
  LET f(n) == n + 1
      RECURSIVE g(_)
      g(n) == IF n = 0 THEN 1 ELSE n * g(n - 1)
      fmap[c \in {1, 2}] == f(c)
      ftor == [c \in {1, 2} |-> f(c)]
  IN x = <<f(2), g(4), fmap[1], fmap[2], ftor[2]>>

Next == x' = x

Spec == Init /\ [][Next]_x
Inv == x = <<3, 24, 2, 3, 3>>
====

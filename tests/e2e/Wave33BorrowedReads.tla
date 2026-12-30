---- MODULE Wave33BorrowedReads ----
EXTENDS Naturals, Sequences, FiniteSets
VARIABLES x, r, f
Init == /\ x = 0
        /\ r = [a |-> 0, b |-> 1]
        /\ f = [i \in 1..2 |-> i]
Next ==
  /\ LET a == b + 1
          b == x
      IN x' = a % 3
  /\ LET pure == x + 1 IN
       \/ (pure = 1 /\ r' = [r EXCEPT !.a = x + 1])
       \/ (pure # 1 /\ r' = [r EXCEPT !.b = x + 1])
  /\ f' = [i \in 1..2 |-> IF i = 1 THEN x ELSE 2 - x]
Inv ==
  /\ x \in 0..2
  /\ LET s == {y \in 1..2 : y > 0} IN s = {1, 2} /\ Cardinality(s) = 2
  /\ (\E z \in 1..2 : f[z] = f[z])
  /\ \A z \in {1, 2} : f[z] \in {0, 1, 2}
  /\ r.a + r.b \in 0..5
  /\ [i \in 1..2 |-> i] = <<1, 2>>
  /\ LET g == [k \in 1..2 |-> k] IN [k \in 1..2 |-> k] = g
====

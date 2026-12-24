---- MODULE ProofAndLetRec ----
EXTENDS Naturals
VARIABLE x
_a == 1
_sum(m) == m + _a
LETREC(n) == LET RECURSIVE G(_, _)
               G(a, k) == IF k = 0 THEN a ELSE G(a + k, k - 1)
           IN G(n, 2)
Init == x = LETREC(0)
Next == x' = IF x < 5 THEN _sum(x) ELSE x
THEOREM T == \A v \in Nat : v >= 0
<1>1. \A v \in Nat : v >= 0
  OBVIOUS
<1>2. QED
  BY <1>1
Inv == x <= 5
====

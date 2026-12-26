---- MODULE LocalLetOps ----
EXTENDS Naturals
VARIABLE x, y

Init == x = 0 /\ y = 0

Next ==
  LET inc(n) == n + 1
      twice(n) == inc(inc(n))
      val == x
  IN
    /\ x < 3
    /\ x' = twice(val)
    /\ y' = val

Spec == Init /\ [][Next]_<<x, y>>

Inv == LET dbl(n) == n * 2 IN dbl(x) >= 0
====

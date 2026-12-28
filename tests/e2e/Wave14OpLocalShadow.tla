---- MODULE Wave14OpLocalShadow ----
EXTENDS Naturals
VARIABLES r, x, y
Init ==
  /\ r = [v |-> 0]
  /\ x = 0
  /\ y = 0
Next ==
  /\ x < 2
  /\ r' = [v |-> (LET r == [v |-> x + 1] IN r.v)]
  /\ x' = (LET x == r.v + 5 IN x) + 1
  /\ y' = (LET bump(k, m) == k + m + 1
               bump2(k, m) == bump(k, m) + 1
           IN bump2(1, 1))
Inv ==
  /\ x <= 6
  /\ y <= 4
  /\ r.v <= 1
  /\ (LET x == 99 IN x = 99)
  /\ x <= 6
  /\ (LET r == [v |-> 7] IN r.v = 7)
  /\ r.v <= 1
  /\ (LET a == 1
            b == 2
            c == 3
            d == 4
            e5 == 5
      IN a + b + c + d + e5 = 15)
  /\ (LET double(k) == k + k
      IN double(3) = 6)
====

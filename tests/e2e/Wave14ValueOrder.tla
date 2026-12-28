---- MODULE Wave14ValueOrder ----
EXTENDS Naturals
VARIABLES f, g, b, t, n
Init ==
  /\ f = [i \in 1..3 |-> i * 2]
  /\ g = <<2, 4, 6>>
  /\ b = [k \in {FALSE, TRUE} |-> IF k THEN 1 ELSE 2]
  /\ t = [i \in 2..4 |-> i]
  /\ n = 0
Next ==
  /\ n < 2
  /\ n' = n + 1
  /\ f' = [f EXCEPT ![2] = f[2] + 1]
  /\ g' = g
  /\ b' = [b EXCEPT ![FALSE] = b[FALSE] + 1]
  /\ t' = t
Inv ==
  /\ f[1] = 2
  /\ f[2] = 4 + n
  /\ f[3] = 6
  /\ g = <<2, 4, 6>>
  /\ [i \in 1..3 |-> i * 2] = <<2, 4, 6>>
  /\ b[FALSE] = 2 + n
  /\ b[TRUE] = 1
  /\ t[2] = 2
  /\ t[3] = 3
  /\ t[4] = 4
  /\ LET sf == [s \in {"a", "b"} |-> IF s = "a" THEN 1 ELSE 2]
     IN sf["a"] = 1 /\ sf["b"] = 2
====

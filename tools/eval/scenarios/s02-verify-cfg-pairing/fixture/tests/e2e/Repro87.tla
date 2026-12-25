---- MODULE Repro87 ----
VARIABLE x
Init == x = 0
Next == x' = x + 1
Inv == x < 2
(* VIOLATION_MARKER *)
====

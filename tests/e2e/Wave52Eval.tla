---- MODULE Wave52Eval ----
EXTENDS Naturals

VARIABLE x, y, f, g

Init ==
  /\ x = 0
  /\ y = 0
  /\ f = [i \in {1, 3} |-> i + 1]
  /\ g = FALSE

Step ==
  /\ x < 2
  /\ LET d == x + 1
         e == d * 2
     IN /\ x # 1
        /\ x' = d
        /\ y' = e
        /\ UNCHANGED <<f, g>>

Alt ==
  /\ x = 1
  /\ x' = 2
  /\ UNCHANGED <<y, f, g>>

Done ==
  /\ x = 2
  /\ UNCHANGED <<x, y, f, g>>

Next == Step \/ Alt \/ Done
Spec == Init /\ [][Next]_vars
Inv == /\ x \in 0..2
       /\ f[1] = 2
       /\ f[3] = 4
       /\ y \in 0..6
====

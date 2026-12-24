---- MODULE MultiLineDecls ----
EXTENDS Naturals

CONSTANTS
  Limit,
  Increment,   \* trailing comma in the declaration list

VARIABLES
  count,
  seen,

Init == count = 0 /\ seen = {}

Step ==
  /\ count < Limit
  /\ count' = count + Increment
  /\ seen' = seen \cup {count'}

Next == Step

Spec == Init /\ [][Next]_<<count, seen>>

TypeOK == count <= Limit

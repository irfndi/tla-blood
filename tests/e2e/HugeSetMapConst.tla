---- MODULE HugeSetMapConst ----
EXTENDS Integers

VARIABLE x

S == {[t \in {"Tag"} |-> [y \in {} |-> 0]] : i \in -900000 .. 0}
ASSUME S = {[t \in {"Tag"} |-> [y \in {} |-> 0]]}

Init == x = 0
Next == x' = x

====

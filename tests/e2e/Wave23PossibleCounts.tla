---- MODULE Wave23PossibleCounts ----
EXTENDS TLC
VARIABLE x
Init == x = 42
N1a == x' = 0 /\ (\/ 1 = 1 \/ 2 = 2 \/ 3 = 3)
N1b == (\/ 1 = 1 \/ 2 = 2 \/ 3 = 3) /\ x' = 1
Next == \/ N1a \/ N1b
HasOne == x = 1
LeaveInit == x = 42 /\ x' # 42
Post == LET p == TLCGet("all:named")["s:_possible"][1] IN /\ p["HasOne"] = 9
                                                           /\ p["LeaveInit"] = 4
====

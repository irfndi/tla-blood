---- MODULE Tlab207CfgOpConst ----
CONSTANTS Send(_, _), InitMem
VARIABLE x
MCSend(a, b) == b = a + 1
MCInit == {0}
Init == x \in InitMem
Next == x < 2 /\ Send(x, x')
Inv == x <= 2
====

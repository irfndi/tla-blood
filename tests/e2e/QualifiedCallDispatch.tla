---- MODULE QualifiedCallDispatch ----
EXTENDS Integers
VARIABLE x, y
Base == INSTANCE QBase
Inc2(a, b) == a + b
Init == Base!Init /\ y = 0
Next == /\ x < 3
        /\ y < 3
        /\ \/ Base!Inc(1) /\ y' = Inc2(y, 1)
           \/ Base!Inc(2) /\ y' = Inc2(y, 2)
Spec == Init /\ [][Next]_<<x, y>>
Inv == Base!Zero = 0 /\ x >= 0
====

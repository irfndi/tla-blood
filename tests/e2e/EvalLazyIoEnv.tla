---- MODULE EvalLazyIoEnv ----
EXTENDS IOUtils
Lazy == [s \in {"a"} |-> [g |-> 1]]
GraphName == IF "PATH" \in DOMAIN IOEnv THEN IOEnv.PATH ELSE ""
TestCase == CASE GraphName /= "" -> [g |-> 1]
              [] OTHER -> [g |-> 2]
VARIABLE x, y
Init == /\ x = Lazy.a.g /\ y = TestCase.g
Next == UNCHANGED <<x, y>>
TypeOK == x = 1 /\ y = 1
Spec == Init /\ [][Next]_<<x, y>>
====

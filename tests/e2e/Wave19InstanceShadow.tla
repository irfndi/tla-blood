---- MODULE Wave19InstanceShadow ----
EXTENDS Wave19StutterBase
VARIABLE s
INSTANCE Wave19StutterGlobals
Init == x = 0 /\ s = 0
Next == x < 1 /\ Inc /\ UNCHANGED s
Spec == Init /\ [][Next]_vars
Inv == x <= 1
====

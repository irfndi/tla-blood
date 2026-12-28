---- MODULE Wave19InitForall ----
VARIABLE s
InitAll(var, S) == \A val \in S: (var = val /\ val \in S)
Init == \/ InitAll(s, {2}) \/ InitAll(s, {6, 7})
Next == UNCHANGED s
Spec == Init /\ [][Next]_s
Inv == s \in {2}
====

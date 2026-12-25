---- MODULE ViewTemporalLasso ----
\* VIEW merges every state into s = 0; the lasso y = 0 -> 1 -> 0 violates
\* [](y = 1 => <>(y = 0)) when tableau consistency uses the edge successor.
EXTENDS Naturals
VARIABLES s, y
Init == s = 0 /\ y = 0
Next == y' = 1 - y /\ UNCHANGED s
Spec == Init /\ [][Next]_<<s, y>>
Prop == [](y = 1 => <>(y = 0))
View == s
====

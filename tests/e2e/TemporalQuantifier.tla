---- MODULE TemporalQuantifier ----
EXTENDS Naturals
VARIABLE hr
Init == hr = 1
Next == hr' = IF hr = 2 THEN 1 ELSE hr + 1
Spec == Init /\ [][Next]_hr
Prop == \E k \in 1..2 : <>[](hr = k)
====

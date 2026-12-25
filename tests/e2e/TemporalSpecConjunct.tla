---- MODULE TemporalSpecConjunct ----
VARIABLE b
Init == b = FALSE
Next == b' = TRUE
Spec == Init /\ [][Next]_b /\ <>(b = TRUE)
EventuallyB == <>(b = TRUE)
====

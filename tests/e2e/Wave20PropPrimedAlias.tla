---- MODULE Wave20PropPrimedAlias ----
EXTENDS Naturals
VARIABLES count, flag
vars == <<count, flag>>
Init == count = 0 /\ flag = FALSE
Next ==
  \/ count < 2 /\ count' = count + 1 /\ UNCHANGED flag
  \/ flag' = ~flag /\ count' = 0
Spec == Init /\ [][Next]_vars
Stable == [][LET current == count alias == current IN alias' = alias]_flag
====

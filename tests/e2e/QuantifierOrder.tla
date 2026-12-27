---- MODULE QuantifierOrder ----
EXTENDS Naturals, Sequences

VARIABLES pick

vars == <<pick>>

Init == pick = <<0, 0, "none">>

\* TLC/everystate enumerate a multi-binder \E with the last binder outermost:
\* (1,10,x), (2,10,x), (1,11,x), (2,11,x), (1,10,y), ...
Next ==
  \E a \in 1..2, b \in 10..11, c \in {"x", "y"}:
    pick' = <<a, b, c>>

Spec == Init /\ [][Next]_vars

\* The fourth generated successor picks <<2, 11, "x">> with TLC's enumeration
\* order, so the violation is reported after 5 distinct states (init + 4).
NotFourth == pick # <<2, 11, "x">>

====

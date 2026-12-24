---- MODULE SpecActionExpr ----
EXTENDS Naturals
VARIABLE s

Spec == /\ s = 0
        /\ [][\/ s < 2 /\ s' = s + 1
              \/ s = 2 /\ s' = 0]_s
Inv == s <= 2
InvFail == s < 2
====

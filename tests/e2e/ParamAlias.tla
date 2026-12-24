---- MODULE ParamAlias ----
EXTENDS Naturals
VARIABLES a, b
Touch(v) == /\ v' = v + 1
            /\ UNCHANGED b
Init == a = 0 /\ b = 0
Next == a < 2 /\ Touch(a)
Inv == b = 0 /\ a <= 2
Spec == Init /\ [][Next]_<<a, b>>
====

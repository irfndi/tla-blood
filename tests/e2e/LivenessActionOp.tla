---- MODULE LivenessActionOp ----
VARIABLES x, y
vars == <<x, y>>
Init == x = 0 /\ y = 0
Next == x' = 1 - x /\ y' = y
Spec == Init /\ [][Next]_vars

\* Angle action over a module-variable alias subscript inside a liveness property.
Live == \A S \in {{0, 1}} : []<>(<<x' = 1>>_vars /\ \E e \in S : e = x')

\* Angle action that no reachable step satisfies.
Bad == []<>(<<x' = 1 /\ x = 1>>_vars)

\* Bracket subscript with an alias: every step satisfies Next.
Square == [][Next]_vars

\* Negated angle action that no step satisfies holds on every step.
Neg == []<>(~(<<x' = 1 /\ y = 1>>_vars))
====

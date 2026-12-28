---- MODULE Wave20PropForall ----
\* TLC splits a bounded `\A k \in S : F` in a PROPERTY into F for each k:
\* `[][A]_v` parts are action properties checked during search (named by the
\* location of F), not a liveness property checked after the state space.
EXTENDS Naturals
VARIABLE s
Init == s = 0
Next == s' = s + 1
Spec == Init /\ [][Next]_s
Prop == \A k \in {6, 9} : [][s' # k]_s /\ <>(s > k)
====

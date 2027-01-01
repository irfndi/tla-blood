---- MODULE SymViewRecordFieldOrder ----
EXTENDS Naturals, TLC

\* TLC compares record fields by their intern token order, not alphabetically:
\* "zebra" is interned before "alpha" here, so the orbit of
\* [zebra |-> a, alpha |-> b] keeps zebra = a.
CONSTANTS a, b, c
VARIABLES u

Init == u \in {[zebra |-> a, alpha |-> b], [zebra |-> c, alpha |-> b]}
Next == UNCHANGED u

View == u.alpha
Sym == Permutations({a, b})
====

---- MODULE TemporalActionOp ----
EXTENDS Naturals
VARIABLE x
Init == x = 0
Next == /\ x < 2
        /\ x' = x + 1
Spec == Init /\ [][Next]_x
TypeOK == x \in 0..2
\* [][P => Q]_vars forms used by goflux specs: an implication for the
\* action inside the temporal brackets.
NoSkip ==
  [][(x = 0 /\ x' = 1) => x' = x + 1]_x
NoBackwards ==
  [][(x = 1) => x' <= x]_x

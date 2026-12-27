---- MODULE Digest ----
EXTENDS Naturals, Functions
VARIABLE x
D == {[a |-> "alpha", b |-> "beta", c |-> "gamma", d |-> "delta", e |-> "epsilon", f |-> "zeta", g |-> "eta", h |-> "theta"],
      [a |-> "iota", b |-> "kappa", c |-> "lambda", d |-> "mu", e |-> "nu", f |-> "xi", g |-> "omicron", h |-> "pi"]}
F == [d \in D |-> d.a]
Init == x = {F[d] : d \in D}
Next == UNCHANGED x
Inv == x = {"alpha", "iota"}
====

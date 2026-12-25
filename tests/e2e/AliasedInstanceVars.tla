---- MODULE AliasedInstanceVars ----
EXTENDS Naturals
---- MODULE Inner ----
  VARIABLE secret
  Step == secret' = secret
====
---- MODULE Plain ----
  VARIABLE p
  Step == p' = p
====
Alias == INSTANCE Inner
INSTANCE Plain
VARIABLE n
NRange == n \in 0..2
Init == n = 0 /\ p = 0
Next == n < 2 /\ n' = n + 1 /\ p' = p
====

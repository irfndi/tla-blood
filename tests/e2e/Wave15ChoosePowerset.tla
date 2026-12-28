---- MODULE Wave15ChoosePowerset ----
EXTENDS Naturals, FiniteSets
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Inv ==
  /\ (CHOOSE c \in SUBSET (1..18) : TRUE) \in SUBSET (1..18)
  /\ (CHOOSE c \in SUBSET (1..20) : \E y \in c : y = 5) = {5}
  /\ (CHOOSE c \in SUBSET (1..20) : \E y \in c : y = 3 /\ 1 \in c) = {1, 3}
====

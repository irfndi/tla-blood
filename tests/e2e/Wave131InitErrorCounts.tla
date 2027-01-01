---- MODULE Wave131InitErrorCounts ----
EXTENDS Naturals
VARIABLE x
Init == x \in {0, 1} /\ 10 \div (1 - x) > 0
Next == UNCHANGED x
====

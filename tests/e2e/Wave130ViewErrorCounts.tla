---- MODULE Wave130ViewErrorCounts ----
EXTENDS Naturals
VARIABLE x
Init == x \in {0, 1}
Next == UNCHANGED x
V == 10 \div (1 - x)
====

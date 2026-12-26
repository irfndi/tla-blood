---- MODULE ExtendsRelations ----
EXTENDS Naturals, Relations
VARIABLE x
Init == x = 0
Next == x' = (x + 1) % 2
Inv == x \in {0, 1}
====

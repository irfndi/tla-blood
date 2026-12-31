---- MODULE MultiProperty ----
EXTENDS Naturals
VARIABLE a
V == 0
Init == a = 0
Next == a' = 1 - a
P == []<> <<a' # a>>_a
Q == []<>(FALSE)
====

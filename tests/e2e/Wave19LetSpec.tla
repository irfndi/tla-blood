---- MODULE Wave19LetSpec ----
EXTENDS Integers
VARIABLES x, y
vars == <<x, y>>
---- MODULE Ctr ----
VARIABLE c
CInit == c = 0
CNext == c' = (c + 1) % 2
====
C(c) == INSTANCE Ctr
MyNext(n) == n
x3(def_arg) == def_arg
Init == x = 0
Next == x' = (x + 1) % 2 /\ C(y)!CNext
Init2 == x = 0 /\ y = 0
Next2 == x' = 1 /\ y' = 1
Spec == LET id(a) == a IN id(Init /\ C(y)!CInit) /\ MyNext([][Next]_vars)
Spec2 == LET id(a(_)) == a(Init2 /\ [][Next2]_vars) IN id(x3)
====

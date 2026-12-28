---- MODULE Wave19ReduceBase ----
EXTENDS Integers
Reduce(op(_, _), fun, from, to, base) ==
  LET reduced[i \in from..to] ==
        IF i = from THEN op(base, fun[i])
        ELSE op(reduced[i - 1], fun[i])
  IN reduced[to]
sum(a, b) == a + b
f(pending) == Reduce(sum, pending, 0, 1, 0)
====

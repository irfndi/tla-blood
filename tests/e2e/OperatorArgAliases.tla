---- MODULE OperatorArgAliases ----
EXTENDS TLC
a \leq b == {a, b}
a (+) b == {a, b}
a \o b == {a, b}
Test(Foo(_, _)) == Foo("a", "b")
ASSUME
  /\ Test(\leq) = {"a", "b"}
  /\ Test(<=) = {"a", "b"}
  /\ Test(=<) = {"a", "b"}
  /\ Test(\oplus) = {"a", "b"}
  /\ Test(\circ) = {"a", "b"}
VARIABLE x
Init == x = 0
Next == x' = x
====

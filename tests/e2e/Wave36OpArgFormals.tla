---- MODULE Wave36OpArgFormals ----
EXTENDS Naturals
VARIABLE x
BoxTest(-._) == -(1 = 1)
-. a == {{"a"}, {"b"}} \ a
a ^+ == {{"a"}, {"b"}} \ a
SetOpTest(Foo(_)) == Foo({{"b"}, {"c"}})
DomainTest(Foo(_)) == Foo([i \in {"a", "b"} |-> i])
Foo1 == BoxTest([])
Foo2 == BoxTest(<>)
ASSUME
  /\ BoxTest(~) = FALSE
  /\ SetOpTest(-.) = - {{"b"}, {"c"}}
  /\ SetOpTest(^+) = {{"b"}, {"c"}} ^+
  /\ SetOpTest(SUBSET) = SUBSET {{"b"}, {"c"}}
  /\ SetOpTest(UNION) = UNION {{"b"}, {"c"}}
  /\ DomainTest(DOMAIN) = DOMAIN [i \in {"a", "b"} |-> i]
Init == x = 0
Next == x' = (x + 1) % 3
Spec == Init /\ [][Next]_x
====

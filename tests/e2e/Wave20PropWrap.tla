---- MODULE Wave20PropWrap ----
EXTENDS Naturals
VARIABLE s
Init == s = 0
Next == s' = s + 1
Spec == Init /\ [][Next]_s
Inv == s # 9
Q(a) == [](s # a)
Steps == LET Small(b) == [][b]_s IN Small(s' < 8)
Prop == Q(5) /\ []Inv /\ [](s # 7) /\ Steps
====

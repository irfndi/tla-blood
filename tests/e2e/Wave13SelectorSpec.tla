---- MODULE Wave13SelectorSpec ----
EXTENDS Naturals
VARIABLE y
G == INSTANCE Wave13SelectorInner WITH x <- y
Init == y = 0
Next == y' = (y + 1) % 3
Spec == Init /\ [][Next]_y /\ WF_y(Next)
Inv == /\ G!Foo = y + 10
       /\ G!Foo!:!y = 10
       /\ G!Bar(3) = y + 6
       /\ G!Bar(3)!:!y(4) = 12
THEOREM Thm == Spec => /\ []Inv /\ []<>(y = 0)
Spec1 == Thm!1
Prop2 == Thm!2!2
====

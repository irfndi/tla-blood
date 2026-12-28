---- MODULE Wave20ParamProps ----
EXTENDS Naturals
I(k) == INSTANCE Wave20ParamInner WITH K <- k
VARIABLE x
Init == x = 0
Next == x' = (x + 1) % 3
Spec == Init /\ [][Next]_x
StepHigh == [][I(1)!AtK' => x = 0]_x
StepLow == [][I(2)!AtK' => x = 0]_x
====

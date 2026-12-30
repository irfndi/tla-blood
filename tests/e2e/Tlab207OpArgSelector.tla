---- MODULE Tlab207OpArgSelector ----
EXTENDS Integers
INSTANCE Tlab207OpArgSelectorBase WITH C <- 4
VARIABLE x
Init == x = 0
Next == x' = x
Inv == /\ OOp2(SOp1b!@, 2, 3) = 5
       /\ OOp2(SOp1c!@!c, 2, 3) = 6
       /\ Def5!<<[4] = 5
====

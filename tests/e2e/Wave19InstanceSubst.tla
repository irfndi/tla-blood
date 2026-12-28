---- MODULE Wave19InstanceSubst ----
EXTENDS Integers
VARIABLE s
pc_translation(self, label, stutter) == self + label + stutter
P == INSTANCE Wave19InstanceSubstBase WITH pc <- pc_translation(1, 2, s)
Init == s = 3
Next == UNCHANGED s
Spec == Init /\ [][Next]_s
Inv == P!PInv
====

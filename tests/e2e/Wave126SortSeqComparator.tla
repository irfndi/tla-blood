---- MODULE Wave126SortSeqComparator ----
EXTENDS Naturals, Sequences, FiniteSets, TLC
VARIABLE x
IsInjective(f) == \A a, b \in DOMAIN f : f[a] = f[b] => a = b
SetToSeq(S) == CHOOSE f \in [1..Cardinality(S) -> S] : IsInjective(f)
Init == x = SortSeq(SetToSeq({1, 2, 3}), LAMBDA a, b : b < a)
Next == UNCHANGED x
Inv == x = <<3, 2, 1>>
====

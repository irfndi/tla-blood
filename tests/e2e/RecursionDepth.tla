---- MODULE RecursionDepth ----
EXTENDS Naturals
VARIABLE n
RECURSIVE SumDown(_)
SumDown(k) == IF k = 0 THEN 0 ELSE k + SumDown(k - 1)
CountSeq(len) == LET CS[j \in Nat] == IF j = 0 THEN 1 ELSE 2 * CS[j - 1] IN CS[len]
Init == n = 0
Next == n' = IF n < 3 THEN n + 1 ELSE 0
Spec == Init /\ [][Next]_n
Inv == SumDown(60) = 1830 /\ CountSeq(5) = 32 /\ n <= 3
====

---- MODULE AssertFail ----
EXTENDS TLC
VARIABLE x
Init == x = 0
Next == x' = 1 /\ Assert(FALSE, "boom")
====

---- MODULE AssumeSemantics ----
EXTENDS TLC, Naturals
VARIABLE x
Init == x = 0
Next == x' = x
TestOp(Op(_,_)) == Op(TRUE, FALSE)
ASSUME
  /\ (\E n \in 1..10 : n = 5)
  /\ (\A n \in 1..10 : n >= 1)
  /\ (1 :> "a" @@ 2 :> "b")[1] = "a"
  /\ TestOp(\land) = FALSE
  /\ TLCGetOrDefault(99, 7) = 7
  /\ ToJson(<<"a\"b">>) = "[\"a\\\"b\"]"
====

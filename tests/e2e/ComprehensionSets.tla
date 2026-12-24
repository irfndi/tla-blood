---- MODULE ComprehensionSets ----
EXTENDS Integers, FiniteSets
VARIABLES x, f
Init == /\ x = 0 /\ f = [i \in 1..2 |-> i]
Next == IF x < 2 THEN (x' = x + 1 /\ f' = [i \in 1..2 |-> IF x' = 1 THEN 1 ELSE 2]) ELSE UNCHANGED <<x, f>>
Spec == Init /\ [][Next]_<<x, f>>
TypeOK == /\ f \in [1..2 -> Nat]
          /\ f \in [1..2 -> {1, 2}]
          /\ [a |-> 1] \in [a : Int]
          /\ [a |-> -1] \notin [a : Nat]
          /\ {1, 2} \in SUBSET (1..2)
          /\ <<1, 2>> \in Nat \X Nat
          /\ <<1, 2>> \in Seq(Int)
          /\ <<1, 2>> \in [1..2 -> Nat]
          /\ (SUBSET (1..20) \subseteq SUBSET (1..20))
          /\ (\E s \in SUBSET (1..20) : s = {})
          /\ (\A n \in [Int -> {0}] : TRUE)
          /\ ({i \in Int : i > 2} \cap {1, 2, 3}) = {3}
          /\ (Nat = Nat)
====

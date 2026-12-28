---- MODULE Wave20RandomSubset ----
EXTENDS Integers, FiniteSets, Randomization
VARIABLES x, p, q
Product == (1..200) \X (1..200) \X (1..200)
BigProduct == (1..4000) \X (1..4000) \X (1..1000)
Fcns == [1..9 -> 1..10]
ASSUME Cardinality(RandomSubset(1000, Product)) = 1000 /\ RandomSubset(1000, Product) \subseteq Product
ASSUME Cardinality(RandomSubset(1000, Fcns)) = 1000 /\ RandomSubset(1000, Fcns) \subseteq Fcns
ASSUME RandomSubset(1, [((1..50000) \X (1..50000)) -> {}]) = {}
Init == /\ x \in RandomSubset(3, Fcns)
        /\ p \in RandomSubset(2, Product)
        /\ q \in RandomSubset(2, BigProduct)
Next == UNCHANGED <<x, p, q>>
Spec == Init /\ [][Next]_<<x, p, q>>
Inv == x \in Fcns /\ p \in Product /\ q \in BigProduct
====

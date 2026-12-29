------------------------------ MODULE Wave26Regressions ------------------------------
EXTENDS Naturals, Integers, Sequences, FiniteSets, FiniteSetsExt, Functions, Folds, Bags, BagsExt, SequencesExt, TLC, TLCExt
VARIABLE x
Init == x = 0
Next == x' = x
App(e, acc) == Append(acc, e)

\* FoldFunctionOnSet over an infinite-domain function comprehension
ASSUME AssertEq(FoldFunctionOnSet(App, <<>>, [i \in Nat |-> i * i], {3, 1, 2}), <<1, 4, 9>>)

\* FoldBag/SumBag/ProductBag reject non-positive bag multiplicities
ASSUME AssertError("bad multiplicity", FoldBag(LAMBDA a, b: a, 0, (5 :> 0)) = 0)
ASSUME AssertError("bad multiplicity", SumBag((5 :> 0)) = 0)
ASSUME AssertError("bad multiplicity", ProductBag(("b" :> -1)) = 0)
ASSUME AssertEq(SumBag((1 :> 2) @@ (-2 :> 1)), 0)
ASSUME AssertEq(ProductBag((0 :> 1) @@ (10000 :> 1000)), 0)

\* SelectInSubSeq/SelectLastInSubSeq reject bounds outside the sequence domain
ASSUME AssertError("oob", SelectInSubSeq(<<1, 2>>, 0, 1, LAMBDA e: TRUE))
ASSUME AssertError("oob", SelectInSubSeq(<<1, 2>>, 1, 3, LAMBDA e: TRUE))
ASSUME AssertError("oob", SelectLastInSubSeq(<<1, 2>>, 2, 5, LAMBDA e: TRUE))
ASSUME AssertEq(SelectInSubSeq(<<1, 2>>, 7, 3, LAMBDA e: TRUE), 0)
ASSUME AssertEq(SelectInSubSeq(<<1, 2, 2>>, 2, 3, LAMBDA e: e = 2), 2)
ASSUME AssertEq(SelectLastInSubSeq(<<1, 2, 2>>, 2, 3, LAMBDA e: e = 2), 3)

\* TLC overridden-set comparison errors
ASSUME AssertError("cmp", Nat = {})
ASSUME AssertError("cmp", {} = Nat)
ASSUME AssertError("cmp", STRING = Nat)
ASSUME AssertError("cmp", Int = STRING)
ASSUME AssertError("cmp", STRING = {})
ASSUME AssertError("cmp", {"a"} # STRING)
ASSUME AssertError("cmp", {} \in {Nat})
ASSUME AssertError("cmp", [s \in {"x"} |-> 1] \in [STRING -> {1}])
ASSUME Nat # Int
ASSUME STRING = STRING
ASSUME [STRING -> {1}] = [STRING -> {1}]
ASSUME ~IsFiniteSet(STRING)
=============================================================================

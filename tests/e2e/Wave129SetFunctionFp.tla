---- MODULE Wave129SetFunctionFp ----
EXTENDS Integers, Sequences, FiniteSets, TLC, TLCExt
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Inv ==
  /\ [Nat -> {}] = {}
  /\ Cardinality([Nat -> {}]) = 0
  /\ Cardinality([Nat -> {"d1"}]) = 1
  /\ Cardinality([Nat -> SUBSET {}]) = 1
  /\ Cardinality(Nat \X {}) = 0
  /\ Cardinality([a : {}, b : {1}]) = 0
  /\ IsFiniteSet([Nat -> {}])
  /\ IsFiniteSet([Nat -> {"d1"}])
  /\ IsFiniteSet(SUBSET {1, 2})
  /\ ~IsFiniteSet(SUBSET Nat)
  /\ IsFiniteSet(Nat \X {})
  /\ IsFiniteSet([a : {1}, b : {2}])
  /\ TLCFP([n1 : {"a"}]) = TLCFP([{"n1"} -> {"a"}])
  /\ TLCFP(<<1, 2>>) # TLCFP(<<2, 1>>)
  /\ TLCFP([Nat -> {}]) = TLCFP({})
====

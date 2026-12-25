---- MODULE StdLibDropIn ----
EXTENDS Naturals, Sequences, FiniteSets, Folds, Functions, FiniteSetsExt, SequencesExt, Bags, BagsExt, TLC, TLCExt, IOUtils, Json, Randomization, VectorClocks, Statistics, Combinatorics, Bitwise, SVG
VARIABLE x
Init == x = 0
Next == UNCHANGED x
Inv ==
  /\ MapThenFoldSet(LAMBDA a, b : a + b, 0, LAMBDA e : e, LAMBDA S : CHOOSE e \in S : TRUE, {1, 2, 3}) = 6
  /\ MapThenFoldSet(LAMBDA a, b : a + b, 0, LAMBDA e : e * 10, LAMBDA S : CHOOSE e \in S : TRUE, {1, 2}) = 30
  /\ FoldSet(LAMBDA a, b : a + b, 0, {1, 2, 3}) = 6
  /\ FoldFunction(LAMBDA a, b : a + b, 0, [i \in 1..3 |-> i]) = 6
  /\ FoldFunctionOnSet(LAMBDA a, b : a + b, 0, [i \in 1..3 |-> i], {1, 2}) = 3
  /\ SumFunctionOnSet([i \in 1..3 |-> i], {1, 2}) = 3
  /\ SumFunction([i \in 1..3 |-> i]) = 6
  /\ ExistsInjection({1, 2}, {1, 2, 3})
  /\ ~ExistsBijection({1, 2}, {1, 2, 3})
  /\ Injection({1}, {1, 2}) = {[i \in {1} |-> 1], [i \in {1} |-> 2]}
  /\ Surjection({1, 2}, {1}) = {[i \in {1, 2} |-> 1]}
  /\ Bijection({1, 2}, {1, 2}) = {[i \in {1, 2} |-> i], [i \in {1, 2} |-> 3 - i]}
  /\ SumSet({1, 2, 3}) = 6
  /\ ProductSet({1, 2, 3}) = 6
  /\ ReduceSet(LAMBDA a, b : a + b, {1, 2, 3}, 0) = 6
  /\ MapThenSumSet(LAMBDA e : e * 2, {1, 2, 3}) = 12
  /\ FlattenSet({{1, 2}, {3}}) = {1, 2, 3}
  /\ SymDiff({1, 2}, {2, 3}) = {1, 3}
  /\ Quantify(1..9, LAMBDA n : n % 2 = 0) = 4
  /\ Max({1, 5, 3}) = 5
  /\ Min({1, 5, 3}) = 1
  /\ Choices({{1, 2}, {3}}) = {{1, 3}, {2, 3}}
  /\ ChooseUnique({1, 2, 3}, LAMBDA n : n = 2) = 2
  /\ Zip(<<1, 2>>, << 3, 4 >>) = << <<1, 3>>, <<2, 4>> >>
  /\ Zip(<<1, 2>>, <<"a", "b">>) = << <<1, "a">>, <<2, "b">> >>
  /\ Interleave(<<1, 3>>, <<2, 4>>) = << <<1>>, <<2>>, <<3>>, <<4>> >>
  /\ FlattenSeq(Interleave(<<1, 3>>, <<2, 4>>)) = <<1, 2, 3, 4>>
  /\ SubSeqs(<<1, 2>>) = {<<>>, <<1>>, <<2>>, <<1, 2>>}
  /\ AllSubSeqs(<<1, 2>>) = {<<>>, <<1>>, <<2>>, <<1, 2>>}
  /\ IndexFirstSubSeq(<<2, 3>>, <<1, 2, 3, 4>>) = 2
  /\ ReplaceSubSeqAt(2, <<9>>, <<2, 3>>, <<1, 2, 3, 4>>) = <<1, 9, 4>>
  /\ ReplaceFirstSubSeq(<<9>>, <<2, 3>>, <<1, 2, 3, 2, 3>>) = <<1, 9, 2, 3>>
  /\ ReplaceAllSubSeqs(<<9>>, <<2, 3>>, <<1, 2, 3, 2, 3>>) = <<1, 9, 9>>
  /\ ReplaceAllSubSeqs(<<2, 2>>, <<1, 1>>, <<1, 1, 1>>) = <<2, 2, 1>>
  /\ ReplaceAllSubSeqs(<<4>>, <<>>, <<>>) = <<4>>
  /\ SelectInSeq(<<3, 4, 5>>, LAMBDA e : e > 3) = 2
  /\ SelectInSubSeq(<<3, 4, 5, 6>>, 2, 4, LAMBDA e : e > 4) = 3
  /\ SelectLastInSeq(<<3, 4, 5>>, LAMBDA e : e > 3) = 3
  /\ SelectLastInSubSeq(<<3, 4, 5, 6>>, 1, 3, LAMBDA e : e > 3) = 3
  /\ Remove(<<1, 2, 1>>, 2) = <<1, 1>>
  /\ ReplaceAll(<<1, 2, 1>>, 1, 9) = <<9, 2, 9>>
  /\ RemoveFirst(<<1, 2, 1>>, 1) = <<2, 1>>
  /\ RemoveFirstMatch(<<1, 2, 3>>, LAMBDA e : e > 1) = <<1, 3>>
  /\ CommonPrefixes({<<1, 2>>, <<1, 3>>}) = {<<>>, <<1>>}
  /\ LongestCommonPrefix({<<1, 2>>, <<1, 3>>}) = <<1>>
  /\ SeqMod(5, 3) = 2
  /\ SeqMod(6, 3) = 3
  /\ ToBag(<<1, 1, 2>>) = [i \in {1, 2} |-> IF i = 1 THEN 2 ELSE 1]
  /\ SetToSeqs({1, 2}) = {<<1, 2>>, <<2, 1>>}
  /\ SetToAllKPermutations({1, 2}) = {<<>>, <<1>>, <<2>>, <<1, 2>>, <<2, 1>>}
  /\ TupleOf({0, 1}, 2) = [1..2 -> {0, 1}]
  /\ FoldBag(LAMBDA a, b : a + b, 0, (1 :> 2) @@ (2 :> 1) @@ (3 :> 3)) = 13
  /\ SumBag((1 :> 2) @@ (2 :> 1) @@ (3 :> 3)) = 13
  /\ ProductBag((1 :> 2) @@ (2 :> 1)) = 2
  /\ MapThenFoldBag(LAMBDA a, b : a + b, 0, LAMBDA e : e, LAMBDA S : CHOOSE e \in S : TRUE, (1 :> 2) @@ (2 :> 1)) = 4
  /\ BagAdd((1 :> 2) @@ (2 :> 1), 1) = (1 :> 3) @@ (2 :> 1)
  /\ BagRemove((1 :> 1) @@ (2 :> 1), 1) = (2 :> 1)
  /\ BagRemoveAll((1 :> 3) @@ (2 :> 1), 1) = (2 :> 1)
  /\ BagCardinality((1 :> 2) @@ (2 :> 1)) = 3
  /\ CopiesIn(1, (1 :> 2) @@ (2 :> 1)) = 2
  /\ BagUnion({(1 :> 2), (2 :> 1), (1 :> 1)}) = (1 :> 3) @@ (2 :> 1)
  /\ BagOfAll(LAMBDA e : e * 2, (1 :> 2) @@ (2 :> 1)) = (2 :> 2) @@ (4 :> 1)
  /\ IsABag((1 :> 2) @@ (2 :> 1))
  /\ ((1 :> 2) @@ (2 :> 1)) \sqsubseteq ((1 :> 2) @@ (2 :> 1) @@ (3 :> 1))
  /\ Cardinality(RandomSubset(2, {1, 2, 3})) = 2
  /\ RandomSubset(2, {1, 2, 3}) \subseteq {1, 2, 3}
  /\ RandomElement({7, 8}) \in {7, 8}
  /\ Cardinality(RandomSetOfSubsets(2, 1, {1, 2})) \leq 2
  /\ (IOExecTemplate(<<"echo %s">>, <<"hi">>)).exitValue = 0
  /\ (IOEnvExec(<<>>, <<"true">>)).exitValue = 0
  /\ (IOEnvExecTemplate(<<>>, <<"true">>, <<>>)).exitValue = 0
  /\ (Serialize(1, "f", <<>>)).exitValue = 0
  /\ atoi("42") = 42
  /\ zeroPadN(42, 5) = "00042"
  /\ zeroPadN(123, 3) = "123"
  /\ ToJsonArray(<<1, 2>>) = "[1, 2]"
  /\ ToJson([i \in 1..2 |-> i]) = "[1, 2]"
  /\ ToJsonObject([a |-> 1]) # "{}"
  /\ IsCausalOrder(<<1, 2>>, LAMBDA e : [i \in {1} |-> e])
  /\ ChiSquare(<<1>>, <<1>>, 0)
  /\ choose(4, 2) = 6
  /\ factorial[5] = 120
  /\ BitwiseAnd(6, 3) = 2
  /\ BitwiseOr(4, 1) = 5
  /\ BitwiseXor(5, 3) = 6
  /\ Not(0) = 4294967295
  /\ shiftR(8, 2) = 2
  /\ ShiftLeft(1, 3) = 8
  /\ (Rect(0, 1, 2, 3, <<>>)).name = "rect"
  /\ (Circle(1, 2, 3, <<>>)).name = "circle"
  /\ (Line(0, 0, 1, 1, <<>>)).name = "line"
  /\ (Text(1, 2, "hi", <<>>)).innerText = "hi"
  /\ (Group(<<>>, <<>>)).name = "g"
  /\ (Svg(<<>>, <<>>)).name = "svg"
  /\ (SVGDoc(<<>>, 0, 0, 10, 10, <<>>)).name = "svg"
  /\ (SVGDoc(<<>>, 0, 0, 10, 10, <<>>)).attrs["xmlns"] = "http://www.w3.org/2000/svg"
  /\ (Image(1, 2, 3, 4, "u", <<>>)).name = "image"
  /\ AssertEq(1 + 1, 2)
  /\ AssertError("boom", TRUE)
  /\ TLCGet("level") \in Nat
  /\ TLCGetOrDefault("nope", 7) = 7
  /\ TLCNoOp(5) = 5
  /\ PickSuccessor(TRUE)
  /\ TLCCache(5, "k") = 5
  /\ TLCGetAndSet("k", LAMBDA a, b : a + b, 1, 0) = 1
  /\ Trace = <<>>
  /\ Sum({1, 2, 3}) = 6
  /\ Product({1, 2, 3}) = 6
  /\ PrintT("hi")
  /\ Print("hi", 5) = 5
  /\ Assert(1 = 1, "ok")
  /\ AssertT(TRUE, "ok")
  /\ TLCDefer(TRUE)
  /\ Any \in STRING
  /\ JavaTime \in Nat
  /\ TLCEval(3) = 3
  /\ TLCModelValue("MV", "T") = "MV"
====
INIT Init
NEXT Next
INVARIANT Inv

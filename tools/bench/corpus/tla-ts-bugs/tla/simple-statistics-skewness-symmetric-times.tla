---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 3
Units50 == StringUnits("sampleSkewness")
Units53 == StringUnits("tested")
Units54 == StringUnits("result")
Units55 == StringUnits("expected")
Units56 == StringUnits("epochTimes")
Units57 == StringUnits("elapsedTimes")
Units58 == StringUnits("symmetricTimes")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units53, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units54, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units55, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units53, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units59 == StringUnits("0")
Units60 == StringUnits("1")
Units61 == <<16385, 12348, 10384, 48>>
Units62 == StringUnits("2")
Units63 == <<8193, 6174, 5192, 24>>
Units64 == StringUnits("3")
Units65 == <<16387, 12348, 10384, 48>>
Units66 == StringUnits("4")
Units67 == <<4097, 3087, 2596, 12>>
Units68 == StringUnits("5")
Units69 == <<16389, 12348, 10384, 48>>
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units59), Ok(a.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<24697, 20768, 96>>, e |-> 14]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units60), Ok(e1.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units61, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units62), Ok(e2.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units63, e |-> 1]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units64), Ok(e3.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units65, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units66), Ok(e4.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units67, e |-> 2]))) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(Units68), Ok(e5.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units69, e |-> 0]))) IN IF IsAbrupt(e6) THEN e6 ELSE
  Ok(e6.s, 6))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), True>>)
Units70 == <<4588, 55407, 9, 19>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units50, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units70, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units50)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units71 == StringUnits("String")
Units72 == <<4588, 55407, 9, 12>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units71, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units72, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units71)
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units54, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_10(t.s, ctx)))
Assignjclcod4f_12(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units55, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units59)))
Statementsjclcod4f_13(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_12(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 195>>, naming |-> [naming |-> "static", sfi |-> Units56, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_14(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units56, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_14(l1.s, ctx, Str(Units56))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_17(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units59), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units60), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units62), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units64), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units66), Ok(e4.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(Units68), Ok(e5.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e6) THEN e6 ELSE
  Ok(e6.s, 6))
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == Arrayjclcod4f_17(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), True>>)
Units73 == <<4588, 55407, 15, 19>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units50, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units73, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units50)
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_19(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units74 == <<4588, 55407, 15, 12>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units71, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units74, Val(c), Undefined, Argumentsjclcod4f_20(c.s, ctx), Units71)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units54, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_21(t.s, ctx)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_22(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_12(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 196, 300>>, naming |-> [naming |-> "static", sfi |-> Units57, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units57, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units57))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_27(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units53, TRUE, <<>>))
Binaryjclcod4f_28(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units54, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units55, TRUE, <<>>))
Logicaljclcod4f_29(s, ctx) ==
  LET r == Unaryjclcod4f_27(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_28(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 301, 336>>, naming |-> [naming |-> "static", sfi |-> Units58, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_30(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_30(l1.s, ctx, Str(Units58))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_13(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_24(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_29(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 112, 111, 99, 104, 84, 105, 109, 101, 115>>, converted, {})
epochTimes == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 108, 97, 112, 115, 101, 100, 84, 105, 109, 101, 115>>, converted, {})
elapsedTimes == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 121, 109, 109, 101, 116, 114, 105, 99, 84, 105, 109, 101, 115>>, converted.args)
symmetricTimes == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ epochTimes
        \/ elapsedTimes
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 60
Units9 == StringUnits("0")
Units11 == StringUnits("1")
Units12 == StringUnits("2")
Units28 == <<1>>
Units89 == StringUnits("stochastic")
Units108 == StringUnits("d2")
Units138 == StringUnits("String")
Units169 == StringUnits("result")
Units255 == StringUnits("tested")
Units256 == StringUnits("expected")
Units257 == StringUnits("quietIntro")
Units258 == StringUnits("risingOnly")
Units259 == StringUnits("averageRecovers")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units255, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units169, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units256, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units255, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units260 == StringUnits("3")
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units9), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units11), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units12), Ok(e2.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units28, e |-> -2]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units260), Ok(e3.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units28, e |-> -1]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(<<52>>), Ok(e4.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e5) THEN e5 ELSE
  Ok(e5.s, 5))
Argumentsjclcod4f_7(s, ctx) ==
  LET a4 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Val(a4)>>)
Units261 == <<4588, 55407, 9, 23>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units89, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units261, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units89)
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == GetValueThen(Calljclcod4f_8(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIterator(e1.s, Val(e1), "sync") IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  Ok(e1p.s, Val(e1p)))
Memberjclcod4f_10(s, ctx) ==
  LET r == Arrayjclcod4f_9(s, ctx) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_11(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units108), pos)
Units262 == <<4588, 55407, 9, 69>>
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == MemberValuejclcod4f_11(s, ctx, Units262) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units263 == <<4588, 55407, 9, 12>>
Calljclcod4f_13(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units138, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units263, Val(c), Undefined, Argumentsjclcod4f_12(c.s, ctx), Units138)
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units169, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_13(t.s, ctx)))
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units256, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units11)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 117>>, naming |-> [naming |-> "static", sfi |-> Units257, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_17(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units257, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_17(l1.s, ctx, Str(Units257))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_20(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units9), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units11), Ok(e1.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units28, e |-> -2]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units12), Ok(e2.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units28, e |-> -1]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units260), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_21(s, ctx) ==
  LET a4 == Arrayjclcod4f_20(s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Val(a4)>>)
Units264 == <<4588, 55407, 15, 23>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units89, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units264, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units89)
Arrayjclcod4f_23(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == GetValueThen(Calljclcod4f_22(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIterator(e1.s, Val(e1), "sync") IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  Ok(e1p.s, Val(e1p)))
Memberjclcod4f_24(s, ctx) ==
  LET r == Arrayjclcod4f_23(s, ctx) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_25(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_24(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units108), pos)
Units265 == <<4588, 55407, 15, 66>>
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == MemberValuejclcod4f_25(s, ctx, Units265) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units266 == <<4588, 55407, 15, 12>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units138, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units266, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units138)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units169, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Statementsjclcod4f_30(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_28(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 118, 231>>, naming |-> [naming |-> "static", sfi |-> Units258, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units258, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_31(l1.s, ctx, Str(Units258))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_33(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units255, TRUE, <<>>))
Binaryjclcod4f_34(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units169, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units256, TRUE, <<>>))
Logicaljclcod4f_35(s, ctx) ==
  LET r == Unaryjclcod4f_33(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_34(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 232, 267>>, naming |-> [naming |-> "static", sfi |-> Units259, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units259, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units259))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_16(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_30(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_35(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<113, 117, 105, 101, 116, 73, 110, 116, 114, 111>>, converted, {})
quietIntro == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 105, 115, 105, 110, 103, 79, 110, 108, 121>>, converted, {})
risingOnly == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<97, 118, 101, 114, 97, 103, 101, 82, 101, 99, 111, 118, 101, 114, 115>>, converted.args)
averageRecovers == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ quietIntro
        \/ risingOnly
Spec == /\ Init
        /\ [][Next]_vars
====
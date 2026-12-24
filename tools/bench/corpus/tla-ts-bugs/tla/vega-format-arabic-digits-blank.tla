---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 71
Units30 == StringUnits("f")
Units151 == StringUnits("0")
Units152 == StringUnits("1")
Units153 == StringUnits("2")
Units171 == StringUnits(",")
Units205 == StringUnits("grouping")
Units215 == StringUnits("thousands")
Units218 == StringUnits("join")
Units221 == StringUnits("numerals")
Units309 == StringUnits("c")
Units326 == StringUnits("charCodeAt")
Units331 == StringUnits("decimal")
Units411 == StringUnits("map")
Units417 == StringUnits("currency")
Units495 == StringUnits("formatFloat")
Units503 == StringUnits("numberFormatLocale")
Units572 == StringUnits("3")
Units573 == StringUnits("4")
Units574 == StringUnits("5")
Units575 == StringUnits("6")
Units577 == StringUnits("7")
Units578 == StringUnits("8")
Units579 == StringUnits("9")
Arraynve86xys_1643(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units151), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Units588 == StringUnits("codes")
Units589 == StringUnits("tested")
Units590 == StringUnits("result")
Units591 == StringUnits("expected")
Units592 == StringUnits("variablePrecision")
Units593 == StringUnits("fixedPrecision")
Units594 == StringUnits("tickShowsValue")
Memberjclcod4f_2(s, ctx) ==
  LET r == LocalValue(s, 1, Units309) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units326), TRUE, Empty))
Units595 == <<4588, 55407, 3, 59>>
Units596 == StringUnits("c.charCodeAt")
Calljclcod4f_3(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_2(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units595, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units596)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_3(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 38, 57>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_4(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == Arrowjclcod4f_4(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units597 == StringUnits("text")
Units598 == StringUnits("split")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units597) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units598), TRUE, Empty))
Units599 == <<4588, 55407, 3, 38>>
Units600 == StringUnits("text.split")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units599, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>), Units600)
Memberjclcod4f_8(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units411), TRUE, Empty))
Units601 == <<4588, 55407, 3, 48>>
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units601, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx))
Memberjclcod4f_10(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units218), TRUE, Empty))
Units602 == <<4588, 55407, 3, 74>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units602, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units171)>>))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_11(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 68>>, naming |-> [naming |-> "static", sfi |-> Units588, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_12(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units588, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_12(l1.s, ctx, Str(Units588))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units589, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units590, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units591, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units589, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units603 == <<32, 1580, 46, 1605, 46>>
Arrayjclcod4f_19(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units151), Ok(a.s, Str(<<>>))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units152), Ok(e1.s, Str(Units603))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units604 == <<1632>>
Units605 == <<1633>>
Units606 == <<1634>>
Units607 == <<1635>>
Units608 == <<1636>>
Units609 == <<1637>>
Units610 == <<1638>>
Units611 == <<1639>>
Units612 == <<1640>>
Units613 == <<1641>>
Arrayjclcod4f_20(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units151), Ok(a.s, Str(Units604))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units152), Ok(e1.s, Str(Units605))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units153), Ok(e2.s, Str(Units606))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units572), Ok(e3.s, Str(Units607))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units573), Ok(e4.s, Str(Units608))) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(Units574), Ok(e5.s, Str(Units609))) IN IF IsAbrupt(e6) THEN e6 ELSE
  LET e7 == ArrayElementResult(Val(a), Str(Units575), Ok(e6.s, Str(Units610))) IN IF IsAbrupt(e7) THEN e7 ELSE
  LET e8 == ArrayElementResult(Val(a), Str(Units577), Ok(e7.s, Str(Units611))) IN IF IsAbrupt(e8) THEN e8 ELSE
  LET e9 == ArrayElementResult(Val(a), Str(Units578), Ok(e8.s, Str(Units612))) IN IF IsAbrupt(e9) THEN e9 ELSE
  LET e10 == ArrayElementResult(Val(a), Str(Units579), Ok(e9.s, Str(Units613))) IN IF IsAbrupt(e10) THEN e10 ELSE
  Ok(e10.s, 10))
Units614 == <<1643>>
Units615 == <<1644>>
Objectjclcod4f_21(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units331), Ok(o.s, Str(Units614))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units215), Ok(p1.s, Str(Units615))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units205), Arraynve86xys_1643(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units417), Arrayjclcod4f_19(p3.s, ctx)) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units221), Arrayjclcod4f_20(p4.s, ctx)) IN IF IsAbrupt(p5) THEN p5 ELSE
  Ok(p5.s, Val(o))
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == Objectjclcod4f_21(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units616 == <<4588, 55407, 11, 18>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units503, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units616, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units503)
Memberjclcod4f_24(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_23(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units495), TRUE, Empty))
Units617 == <<4588, 55407, 11, 173>>
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_24(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units617, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units30)>>))
Units618 == <<4588, 55407, 11, 189>>
Units619 == <<5>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units618, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units619, e |-> -2])>>))
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units620 == <<4588, 55407, 11, 12>>
Calljclcod4f_28(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units588, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units620, Val(c), Undefined, Argumentsjclcod4f_27(c.s, ctx), Units588)
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units590, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_28(t.s, ctx)))
Units621 == StringUnits("1633,1643,1634,1637")
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units591, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units621)))
Statementsjclcod4f_31(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_29(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_30(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 69, 327>>, naming |-> [naming |-> "static", sfi |-> Units592, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units592, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_32(l1.s, ctx, Str(Units592))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units622 == <<4588, 55407, 17, 18>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units503, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units622, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units503)
Memberjclcod4f_41(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_40(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units495), TRUE, Empty))
Units623 == <<4588, 55407, 17, 173>>
Units624 == StringUnits(".2f")
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_41(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units623, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units624)>>))
Units625 == <<4588, 55407, 17, 191>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_42(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units625, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units619, e |-> -2])>>))
Argumentsjclcod4f_44(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_43(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units626 == <<4588, 55407, 17, 12>>
Calljclcod4f_45(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units588, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units626, Val(c), Undefined, Argumentsjclcod4f_44(c.s, ctx), Units588)
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units590, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_45(t.s, ctx)))
Statementsjclcod4f_48(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_46(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_30(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 328, 588>>, naming |-> [naming |-> "static", sfi |-> Units593, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_49(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units593, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_49(l1.s, ctx, Str(Units593))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_51(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units589, TRUE, <<>>))
Binaryjclcod4f_52(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units590, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units591, TRUE, <<>>))
Logicaljclcod4f_53(s, ctx) ==
  LET r == Unaryjclcod4f_51(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_52(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 589, 624>>, naming |-> [naming |-> "static", sfi |-> Units594, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_54(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_55(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units594, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_54(l1.s, ctx, Str(Units594))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_31(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_48(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_53(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<118, 97, 114, 105, 97, 98, 108, 101, 80, 114, 101, 99, 105, 115, 105, 111, 110>>, converted, {})
variablePrecision == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 105, 120, 101, 100, 80, 114, 101, 99, 105, 115, 105, 111, 110>>, converted, {})
fixedPrecision == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<116, 105, 99, 107, 83, 104, 111, 119, 115, 86, 97, 108, 117, 101>>, converted.args)
tickShowsValue == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ variablePrecision
        \/ fixedPrecision
Spec == /\ Init
        /\ [][Next]_vars
====
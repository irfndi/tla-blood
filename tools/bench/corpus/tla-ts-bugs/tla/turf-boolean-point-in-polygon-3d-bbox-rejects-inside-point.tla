---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 10
Units107 == StringUnits("type")
Units109 == StringUnits("Feature")
Units110 == StringUnits("geometry")
Units116 == StringUnits("coordinates")
Objectnve86xys_826(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Units143 == StringUnits("bbox")
Units149 == StringUnits("Polygon")
Units150 == StringUnits("0")
Units157 == StringUnits("booleanPointInPolygon")
Units361 == StringUnits("tested")
Units362 == StringUnits("answer")
Units363 == StringUnits("parcel")
Units364 == StringUnits("pointInPolygonWithBoxOfSix")
Units365 == StringUnits("pointInPolygonWithBoxOfFour")
Units366 == StringUnits("bboxDoesNotHideInsidePoint")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units361, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units362, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units367 == StringUnits("1")
Units368 == StringUnits("2")
Arrayjclcod4f_5(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units150), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units367), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 40, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units368), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units150), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 20, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units367), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 40, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units368), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units150), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 20, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units367), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 50, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units368), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units150), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units367), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 50, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units368), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Units369 == StringUnits("3")
Units370 == StringUnits("4")
Arrayjclcod4f_10(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units150), Arrayjclcod4f_5(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units367), Arrayjclcod4f_6(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units368), Arrayjclcod4f_7(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units369), Arrayjclcod4f_8(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units370), Arrayjclcod4f_5(e4.s, ctx)) IN IF IsAbrupt(e5) THEN e5 ELSE
  Ok(e5.s, 5))
Arrayjclcod4f_11(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units150), Arrayjclcod4f_10(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_12(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units107), Ok(o.s, Str(Units149))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units116), Arrayjclcod4f_11(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Units371 == StringUnits("properties")
Objectjclcod4f_13(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units107), Ok(o.s, Str(Units109))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units143), LocalValue(p1.s, 1, Units143)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units371), Objectnve86xys_826(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units110), Objectjclcod4f_12(p3.s, ctx)) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Objectjclcod4f_13(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 200>>, naming |-> [naming |-> "static", sfi |-> Units363, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_14(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units363, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_14(l1.s, ctx, Str(Units363))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units361, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_17(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units150), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 15, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units367), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 45, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_18(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units150), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units367), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 40, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units368), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units369), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 20, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units370), Ok(e4.s, Num([k |-> "int", neg |-> FALSE, i |-> 50, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(<<53>>), Ok(e5.s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e6) THEN e6 ELSE
  Ok(e6.s, 6))
Argumentsjclcod4f_19(s, ctx) ==
  LET a1 == Arrayjclcod4f_18(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units372 == <<4588, 55407, 18, 51>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units363, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units372, Val(c), Undefined, Argumentsjclcod4f_19(c.s, ctx), Units363)
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == Arrayjclcod4f_17(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_20(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units373 == <<4588, 55407, 18, 19>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units157, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units373, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units157)
Argumentsjclcod4f_23(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units374 == StringUnits("String")
Units375 == <<4588, 55407, 18, 12>>
Calljclcod4f_24(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units374, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units375, Val(c), Undefined, Argumentsjclcod4f_23(c.s, ctx), Units374)
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units362, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_24(t.s, ctx)))
Statementsjclcod4f_26(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_16(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_25(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 201, 312>>, naming |-> [naming |-> "static", sfi |-> Units364, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_27(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units364, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_27(l1.s, ctx, Str(Units364))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_31(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units150), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units367), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 40, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units368), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 20, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units369), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 50, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == Arrayjclcod4f_31(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units376 == <<4588, 55407, 23, 51>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units363, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units376, Val(c), Undefined, Argumentsjclcod4f_32(c.s, ctx), Units363)
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == Arrayjclcod4f_17(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_33(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units377 == <<4588, 55407, 23, 19>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units157, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units377, Val(c), Undefined, Argumentsjclcod4f_34(c.s, ctx), Units157)
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units378 == <<4588, 55407, 23, 12>>
Calljclcod4f_37(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units374, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units378, Val(c), Undefined, Argumentsjclcod4f_36(c.s, ctx), Units374)
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units362, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_37(t.s, ctx)))
Statementsjclcod4f_39(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_16(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_38(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 313, 416>>, naming |-> [naming |-> "static", sfi |-> Units365, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units365, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_40(l1.s, ctx, Str(Units365))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_42(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units361, TRUE, <<>>))
Units379 == StringUnits("true")
Binaryjclcod4f_43(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units362, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units379)))
Logicaljclcod4f_44(s, ctx) ==
  LET r == Unaryjclcod4f_42(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_43(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 417, 450>>, naming |-> [naming |-> "static", sfi |-> Units366, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units366, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units366))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_26(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_39(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_44(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 111, 105, 110, 116, 73, 110, 80, 111, 108, 121, 103, 111, 110, 87, 105, 116, 104, 66, 111, 120, 79, 102, 83, 105, 120>>, converted, {}, a, "pointInPolygonWithBoxOfSix throws: ", ", at model.ts:16")
pointInPolygonWithBoxOfSix == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 111, 105, 110, 116, 73, 110, 80, 111, 108, 121, 103, 111, 110, 87, 105, 116, 104, 66, 111, 120, 79, 102, 70, 111, 117, 114>>, converted, {}, a, "pointInPolygonWithBoxOfFour throws: ", ", at model.ts:21")
pointInPolygonWithBoxOfFour == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<98, 98, 111, 120, 68, 111, 101, 115, 78, 111, 116, 72, 105, 100, 101, 73, 110, 115, 105, 100, 101, 80, 111, 105, 110, 116>>, converted.args)
bboxDoesNotHideInsidePoint == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ pointInPolygonWithBoxOfSix
        \/ pointInPolygonWithBoxOfFour
Spec == /\ Init
        /\ [][Next]_vars
====
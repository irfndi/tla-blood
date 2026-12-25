---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 180
Units44 == StringUnits("callable")
Units66 == StringUnits("String")
Units79 == StringUnits("0")
Units81 == StringUnits("1")
Units240 == StringUnits("intersects")
Units294 == StringUnits("2")
Units355 == StringUnits("dim")
Units440 == StringUnits("type")
Units543 == StringUnits("pos")
Units562 == StringUnits("dir")
Units624 == StringUnits("r")
Units802 == StringUnits("ray")
Units811 == StringUnits("sphere")
Units874 == StringUnits("circle")
Units900 == StringUnits("tested")
Units901 == StringUnits("result")
Units902 == StringUnits("expected")
Units903 == StringUnits("cameraRay")
Units904 == StringUnits("planRay")
Units905 == StringUnits("pairHasHandler")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units900, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units901, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units902, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units900, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units79), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units81), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units294), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units79), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units81), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units294), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Units906 == StringUnits("ray3")
Objectjclcod4f_8(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units440), Ok(o.s, Str(Units906))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units355), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units543), Arrayjclcod4f_6(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units562), Arrayjclcod4f_7(p3.s, ctx)) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units79), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units81), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units294), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Objectjclcod4f_10(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units440), Ok(o.s, Str(Units811))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units355), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units543), Arrayjclcod4f_9(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units624), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Objectjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_10(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_12(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units240, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units44), TRUE, Empty))
Units907 == <<4588, 55407, 9, 30>>
Units908 == StringUnits("intersects.callable")
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units907, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx), Units908)
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units909 == <<4588, 55407, 9, 12>>
Calljclcod4f_15(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units66, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units909, Val(c), Undefined, Argumentsjclcod4f_14(c.s, ctx), Units66)
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units901, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_15(t.s, ctx)))
Units910 == StringUnits("true")
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units902, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units910)))
Statementsjclcod4f_18(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_16(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_17(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 207>>, naming |-> [naming |-> "static", sfi |-> Units903, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units903, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_19(l1.s, ctx, Str(Units903))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_22(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units79), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units81), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_23(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units79), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units81), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Objectjclcod4f_24(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units440), Ok(o.s, Str(Units802))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units355), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units543), Arrayjclcod4f_22(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units562), Arrayjclcod4f_23(p3.s, ctx)) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Arrayjclcod4f_25(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units79), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units81), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Objectjclcod4f_26(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units440), Ok(o.s, Str(Units874))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units355), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units543), Arrayjclcod4f_25(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units624), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == Objectjclcod4f_24(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_26(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units911 == <<4588, 55407, 18, 30>>
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units911, Val(c).f, Val(c).this, Argumentsjclcod4f_27(c.s, ctx), Units908)
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_29(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units912 == <<4588, 55407, 18, 12>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units66, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units912, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units66)
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units901, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_31(t.s, ctx)))
Statementsjclcod4f_34(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_32(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_17(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 208, 404>>, naming |-> [naming |-> "static", sfi |-> Units904, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_35(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units904, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_35(l1.s, ctx, Str(Units904))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_37(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units900, TRUE, <<>>))
Binaryjclcod4f_38(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units901, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units902, TRUE, <<>>))
Logicaljclcod4f_39(s, ctx) ==
  LET r == Unaryjclcod4f_37(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_38(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 405, 440>>, naming |-> [naming |-> "static", sfi |-> Units905, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units905, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_40(l1.s, ctx, Str(Units905))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_18(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_34(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_39(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 97, 109, 101, 114, 97, 82, 97, 121>>, converted, {})
cameraRay == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 108, 97, 110, 82, 97, 121>>, converted, {})
planRay == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<112, 97, 105, 114, 72, 97, 115, 72, 97, 110, 100, 108, 101, 114>>, converted.args)
pairHasHandler == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ cameraRay
        \/ planRay
Spec == /\ Init
        /\ [][Next]_vars
====
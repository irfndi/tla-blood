---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 703
Units365 == StringUnits("dtype")
Units408 == StringUnits("generic")
Units426 == StringUnits("shape")
Arraynve86xys_308(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units475 == StringUnits("0")
Units549 == StringUnits("String")
Unarynve86xys_1057(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units779 == StringUnits("1")
Units922 == StringUnits("v")
Units1006 == StringUnits("order")
Units1027 == StringUnits("strides")
Arraynve86xys_1950(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units475), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Units1042 == StringUnits("row-major")
Units1082 == StringUnits("offset")
Units1129 == StringUnits("data")
Units1308 == StringUnits("2")
Units1309 == StringUnits("3")
Units4823 == StringUnits("tested")
Units4824 == StringUnits("result")
Units4825 == StringUnits("expected")
Units4826 == StringUnits("stationView")
Units4827 == StringUnits("packedView")
Units4828 == StringUnits("firstMatch")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4823, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4824, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4825, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4823, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units475), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units779), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units1308), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units1309), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units475), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units779), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units1308), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units475), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units779), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units1308), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Objectjclcod4f_9(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1129), Arrayjclcod4f_6(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units426), Arrayjclcod4f_7(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units1027), Arrayjclcod4f_8(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units1082), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units1006), Ok(p4.s, Str(Units1042))) IN IF IsAbrupt(p5) THEN p5 ELSE
  LET p6 == CreateDataThen(Val(o), Str(Units365), Ok(p5.s, Str(Units408))) IN IF IsAbrupt(p6) THEN p6 ELSE
  Ok(p6.s, Val(o))
Arrayjclcod4f_11(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units475), Unarynve86xys_1057(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_14(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1129), Arrayjclcod4f_11(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units426), Arraynve86xys_308(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units1027), Arraynve86xys_1950(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units1082), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units1006), Ok(p4.s, Str(Units1042))) IN IF IsAbrupt(p5) THEN p5 ELSE
  LET p6 == CreateDataThen(Val(o), Str(Units365), Ok(p5.s, Str(Units408))) IN IF IsAbrupt(p6) THEN p6 ELSE
  Ok(p6.s, Val(o))
Arrayjclcod4f_15(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units475), Objectjclcod4f_9(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units779), Objectjclcod4f_14(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Binaryjclcod4f_16(s, ctx) ==
  LET r == LocalValue(s, 1, Units922) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_16(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 240, 249>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_17(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == Arrayjclcod4f_15(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrowjclcod4f_17(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units4829 == StringUnits("run")
Units4830 == <<4588, 55407, 9, 19>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4829, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4830, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units4829)
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_19(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4831 == <<4588, 55407, 9, 12>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units549, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4831, Val(c), Undefined, Argumentsjclcod4f_20(c.s, ctx), Units549)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4824, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_21(t.s, ctx)))
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4825, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1308)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_22(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_23(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 272>>, naming |-> [naming |-> "static", sfi |-> Units4826, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4826, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units4826))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_30(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units475), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units779), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units1308), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Objectjclcod4f_31(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1129), Arrayjclcod4f_6(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units426), Arrayjclcod4f_7(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units1027), Arrayjclcod4f_30(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units1082), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units1006), Ok(p4.s, Str(Units1042))) IN IF IsAbrupt(p5) THEN p5 ELSE
  LET p6 == CreateDataThen(Val(o), Str(Units365), Ok(p5.s, Str(Units408))) IN IF IsAbrupt(p6) THEN p6 ELSE
  Ok(p6.s, Val(o))
Arrayjclcod4f_37(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units475), Objectjclcod4f_31(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units779), Objectjclcod4f_14(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 512, 521>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == Arrayjclcod4f_37(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrowjclcod4f_39(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units4832 == <<4588, 55407, 15, 19>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4829, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4832, Val(c), Undefined, Argumentsjclcod4f_40(c.s, ctx), Units4829)
Argumentsjclcod4f_42(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_41(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4833 == <<4588, 55407, 15, 12>>
Calljclcod4f_43(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units549, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4833, Val(c), Undefined, Argumentsjclcod4f_42(c.s, ctx), Units549)
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4824, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_43(t.s, ctx)))
Statementsjclcod4f_46(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_44(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_23(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 273, 544>>, naming |-> [naming |-> "static", sfi |-> Units4827, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4827, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units4827))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_49(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units4823, TRUE, <<>>))
Binaryjclcod4f_50(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4824, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4825, TRUE, <<>>))
Logicaljclcod4f_51(s, ctx) ==
  LET r == Unaryjclcod4f_49(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_50(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 545, 580>>, naming |-> [naming |-> "static", sfi |-> Units4828, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4828, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_52(l1.s, ctx, Str(Units4828))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_24(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_46(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_51(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 116, 97, 116, 105, 111, 110, 86, 105, 101, 119>>, converted, {})
stationView == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 97, 99, 107, 101, 100, 86, 105, 101, 119>>, converted, {})
packedView == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<102, 105, 114, 115, 116, 77, 97, 116, 99, 104>>, converted.args)
firstMatch == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ stationView
        \/ packedView
Spec == /\ Init
        /\ [][Next]_vars
====
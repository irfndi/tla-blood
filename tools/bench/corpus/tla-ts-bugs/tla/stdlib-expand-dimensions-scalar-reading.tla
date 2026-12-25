---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 911
Units35 == StringUnits("x")
Units5 == StringUnits("0")
Units1400 == StringUnits("generic")
Units4542 == StringUnits("column-major")
Array7vrn19j1_25(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units417 == StringUnits("get")
Units4541 == StringUnits("row-major")
Units94 == StringUnits("String")
Units4896 == StringUnits("ndarray")
Arraynve86xys_1728(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units5), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Units5794 == StringUnits("expandDimensions")
Units5808 == StringUnits("tested")
Units5809 == StringUnits("result")
Units5810 == StringUnits("expected")
Units5811 == StringUnits("rowMajor")
Units5812 == StringUnits("columnMajor")
Units5813 == StringUnits("retainedReading")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5808, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5809, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5810, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_5(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units5), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_8(s, ctx) ==
  LET a2 == Arrayjclcod4f_5(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Array7vrn19j1_25(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Arraynve86xys_1728(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units1400), Val(a2), Val(a3), Val(a4), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Str(Units4541)>>)
Units5814 == <<4588, 55407, 9, 13>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4896, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5814, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units4896)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units35, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_9(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5808, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units35) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), False>>)
Units5815 == <<4588, 55407, 11, 19>>
Calljclcod4f_13(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5794, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5815, Val(c), Undefined, Argumentsjclcod4f_12(c.s, ctx), Units5794)
Memberjclcod4f_14(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units417), TRUE, Empty))
Units5816 == <<4588, 55407, 11, 49>>
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units5816, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>))
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5817 == <<4588, 55407, 11, 12>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5817, Val(c), Undefined, Argumentsjclcod4f_16(c.s, ctx), Units94)
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5809, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_17(t.s, ctx)))
Memberjclcod4f_19(s, ctx) ==
  LET r == LocalValue(s, 1, Units35) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units417), TRUE, Empty))
Units5818 == <<4588, 55407, 12, 23>>
Units5819 == StringUnits("x.get")
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5818, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units5819)
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_20(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5820 == <<4588, 55407, 12, 14>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5820, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units94)
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5810, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_22(t.s, ctx)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_10(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_23(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_24(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 176>>, naming |-> [naming |-> "static", sfi |-> Units5811, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5811, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units5811))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_30(s, ctx) ==
  LET a2 == Arrayjclcod4f_5(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Array7vrn19j1_25(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Arraynve86xys_1728(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units1400), Val(a2), Val(a3), Val(a4), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Str(Units4542)>>)
Units5821 == <<4588, 55407, 16, 13>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4896, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5821, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units4896)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units35, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_31(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units5822 == <<4588, 55407, 18, 19>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5794, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5822, Val(c), Undefined, Argumentsjclcod4f_12(c.s, ctx), Units5794)
Memberjclcod4f_36(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units417), TRUE, Empty))
Units5823 == <<4588, 55407, 18, 49>>
Calljclcod4f_37(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_36(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units5823, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>))
Argumentsjclcod4f_38(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_37(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5824 == <<4588, 55407, 18, 12>>
Calljclcod4f_39(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5824, Val(c), Undefined, Argumentsjclcod4f_38(c.s, ctx), Units94)
Assignjclcod4f_40(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5809, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_39(t.s, ctx)))
Units5825 == <<4588, 55407, 19, 23>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5825, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units5819)
Argumentsjclcod4f_43(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_42(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5826 == <<4588, 55407, 19, 14>>
Calljclcod4f_44(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5826, Val(c), Undefined, Argumentsjclcod4f_43(c.s, ctx), Units94)
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5810, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_44(t.s, ctx)))
Statementsjclcod4f_46(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_32(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_40(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_45(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_46(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 177, 355>>, naming |-> [naming |-> "static", sfi |-> Units5812, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5812, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units5812))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_49(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units5808, TRUE, <<>>))
Binaryjclcod4f_50(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5809, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units5810, TRUE, <<>>))
Logicaljclcod4f_51(s, ctx) ==
  LET r == Unaryjclcod4f_49(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_50(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 356, 391>>, naming |-> [naming |-> "static", sfi |-> Units5813, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5813, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_52(l1.s, ctx, Str(Units5813))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_51(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 111, 119, 77, 97, 106, 111, 114>>, converted, {})
rowMajor == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 111, 108, 117, 109, 110, 77, 97, 106, 111, 114>>, converted, {})
columnMajor == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 116, 97, 105, 110, 101, 100, 82, 101, 97, 100, 105, 110, 103>>, converted.args)
retainedReading == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ rowMajor
        \/ columnMajor
Spec == /\ Init
        /\ [][Next]_vars
====
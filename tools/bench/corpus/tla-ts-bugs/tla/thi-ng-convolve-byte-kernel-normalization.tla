---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 759
Units909 == StringUnits("Float32Array")
Units891 == StringUnits("Uint8Array")
Units35 == StringUnits("0")
Units36 == StringUnits("1")
Units86 == StringUnits("2")
Units244 == StringUnits("String")
Units737 == StringUnits("FLOAT_GRAY")
Units1186 == StringUnits("result")
Units1485 == StringUnits("floatBuffer")
Units2188 == StringUnits("defLargeKernel")
Units3188 == StringUnits("row")
Units3308 == StringUnits("tested")
Units3309 == StringUnits("expected")
Units3310 == StringUnits("byteWeights")
Units3311 == StringUnits("arrayWeights")
Units3312 == StringUnits("centerKeepsHalf")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3308, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1186, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3309, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3308, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units35), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units36), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units86), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3313 == <<4588, 55407, 10, 45>>
Newjclcod4f_8(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units909, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units3313, Val(r), Argumentsjclcod4f_7(r.s, ctx), Units909)
Argumentsjclcod4f_9(s, ctx) ==
  LET a3 == IdentifierValue(s, ctx.lex, Units737, TRUE, <<>>) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Newjclcod4f_8(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a3), Val(a4)>>)
Units3314 == <<4588, 55407, 10, 15>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1485, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3314, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units1485)
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units3188, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_10(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units3188) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Arrayjclcod4f_13(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units35), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units36), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units86), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == Arrayjclcod4f_13(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3315 == <<4588, 55407, 11, 34>>
Newjclcod4f_15(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units891, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units3315, Val(r), Argumentsjclcod4f_14(r.s, ctx), Units891)
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == Newjclcod4f_15(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), True>>)
Units3316 == <<4588, 55407, 11, 19>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2188, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3316, Val(c), Undefined, Argumentsjclcod4f_16(c.s, ctx), Units2188)
Units3317 == <<4588, 55407, 11, 72>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3317, Val(c).f, Val(c).this, Argumentsjclcod4f_12(c.s, ctx))
Units3318 == <<4588, 55407, 11, 77>>
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3318, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>))
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_19(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3319 == <<4588, 55407, 11, 12>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3319, Val(c), Undefined, Argumentsjclcod4f_20(c.s, ctx), Units244)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1186, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_21(t.s, ctx)))
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3309, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<48, 46, 53>>)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_22(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_23(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_24(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 208>>, naming |-> [naming |-> "static", sfi |-> Units3310, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3310, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units3310))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3320 == <<4588, 55407, 17, 45>>
Newjclcod4f_30(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units909, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units3320, Val(r), Argumentsjclcod4f_7(r.s, ctx), Units909)
Argumentsjclcod4f_31(s, ctx) ==
  LET a3 == IdentifierValue(s, ctx.lex, Units737, TRUE, <<>>) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Newjclcod4f_30(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a3), Val(a4)>>)
Units3321 == <<4588, 55407, 17, 15>>
Calljclcod4f_32(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1485, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3321, Val(c), Undefined, Argumentsjclcod4f_31(c.s, ctx), Units1485)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units3188, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_32(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == Arrayjclcod4f_13(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), True>>)
Units3322 == <<4588, 55407, 18, 19>>
Calljclcod4f_37(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2188, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3322, Val(c), Undefined, Argumentsjclcod4f_36(c.s, ctx), Units2188)
Units3323 == <<4588, 55407, 18, 56>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3323, Val(c).f, Val(c).this, Argumentsjclcod4f_12(c.s, ctx))
Units3324 == <<4588, 55407, 18, 61>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3324, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>))
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3325 == <<4588, 55407, 18, 12>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3325, Val(c), Undefined, Argumentsjclcod4f_40(c.s, ctx), Units244)
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1186, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_41(t.s, ctx)))
Statementsjclcod4f_44(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_33(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_42(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_23(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_44(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 209, 400>>, naming |-> [naming |-> "static", sfi |-> Units3311, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3311, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units3311))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_47(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3308, TRUE, <<>>))
Binaryjclcod4f_48(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1186, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3309, TRUE, <<>>))
Logicaljclcod4f_49(s, ctx) ==
  LET r == Unaryjclcod4f_47(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_48(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 401, 436>>, naming |-> [naming |-> "static", sfi |-> Units3312, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3312, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units3312))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_49(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<98, 121, 116, 101, 87, 101, 105, 103, 104, 116, 115>>, converted, {})
byteWeights == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 114, 114, 97, 121, 87, 101, 105, 103, 104, 116, 115>>, converted, {})
arrayWeights == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 101, 110, 116, 101, 114, 75, 101, 101, 112, 115, 72, 97, 108, 102>>, converted.args)
centerKeepsHalf == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ byteWeights
        \/ arrayWeights
Spec == /\ Init
        /\ [][Next]_vars
====
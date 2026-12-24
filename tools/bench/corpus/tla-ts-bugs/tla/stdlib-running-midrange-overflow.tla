---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 13
Units47 == StringUnits("incrmidrange")
Units56 == StringUnits("tested")
Units57 == StringUnits("result")
Units58 == StringUnits("expected")
Units59 == StringUnits("largeReadings")
Units60 == StringUnits("ordinaryReadings")
Units61 == StringUnits("midpointMatchesExtremes")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units56, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units57, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units56, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units62 == <<4588, 55407, 9, 15>>
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units47, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units62, Val(c), Undefined, Ok(c.s, <<>>), Units47)
Units63 == StringUnits("acc")
Declarejclcod4f_7(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units63, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_6(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units64 == <<4588, 55407, 10, 3>>
Units65 == <<29747, 31064, 27772, 227>>
Calljclcod4f_8(s, ctx) ==
  LET c == LocalValue(s, 1, Units63) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units64, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units65, e |-> 970])>>), Units63)
Units66 == <<4588, 55407, 11, 19>>
Units67 == <<11155, 28033, 14510, 85>>
Calljclcod4f_9(s, ctx) ==
  LET c == LocalValue(s, 1, Units63) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units66, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units67, e |-> 972])>>), Units63)
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units68 == StringUnits("String")
Units69 == <<4588, 55407, 11, 12>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units68, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units69, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units68)
Assignjclcod4f_12(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units57, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_11(t.s, ctx)))
Units70 == StringUnits("1e+308")
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units70)))
Statementsjclcod4f_14(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_8(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_12(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_13(q4.s, ctx), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_14(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 126>>, naming |-> [naming |-> "static", sfi |-> Units59, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_15(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units59, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_15(l1.s, ctx, Str(Units59))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units71 == <<4588, 55407, 17, 15>>
Calljclcod4f_18(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units47, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units71, Val(c), Undefined, Ok(c.s, <<>>), Units47)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units63, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_18(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units72 == <<4588, 55407, 18, 3>>
Calljclcod4f_20(s, ctx) ==
  LET c == LocalValue(s, 1, Units63) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units72, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0])>>), Units63)
Units73 == <<4588, 55407, 19, 3>>
Calljclcod4f_21(s, ctx) ==
  LET c == LocalValue(s, 1, Units63) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units73, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0])>>), Units63)
Units74 == <<4588, 55407, 20, 19>>
Calljclcod4f_22(s, ctx) ==
  LET c == LocalValue(s, 1, Units63) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units74, Val(c), Undefined, Ok(c.s, <<>>), Units63)
Argumentsjclcod4f_23(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units75 == <<4588, 55407, 20, 12>>
Calljclcod4f_24(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units68, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units75, Val(c), Undefined, Argumentsjclcod4f_23(c.s, ctx), Units68)
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units57, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_24(t.s, ctx)))
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<49, 48>>)))
Statementsjclcod4f_27(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_19(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_20(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_21(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_25(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_26(q5.s, ctx), Val(q5))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_27(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 127, 248>>, naming |-> [naming |-> "static", sfi |-> Units60, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_28(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units60, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_28(l1.s, ctx, Str(Units60))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_30(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units56, TRUE, <<>>))
Binaryjclcod4f_31(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units57, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units58, TRUE, <<>>))
Logicaljclcod4f_32(s, ctx) ==
  LET r == Unaryjclcod4f_30(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_31(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 249, 284>>, naming |-> [naming |-> "static", sfi |-> Units61, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units61, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units61))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_32(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 97, 114, 103, 101, 82, 101, 97, 100, 105, 110, 103, 115>>, converted, {})
largeReadings == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 114, 100, 105, 110, 97, 114, 121, 82, 101, 97, 100, 105, 110, 103, 115>>, converted, {})
ordinaryReadings == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 105, 100, 112, 111, 105, 110, 116, 77, 97, 116, 99, 104, 101, 115, 69, 120, 116, 114, 101, 109, 101, 115>>, converted.args)
midpointMatchesExtremes == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ largeReadings
        \/ ordinaryReadings
Spec == /\ Init
        /\ [][Next]_vars
====
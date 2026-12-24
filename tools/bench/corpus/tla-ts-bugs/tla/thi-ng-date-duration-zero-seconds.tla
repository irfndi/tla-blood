---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 57
Units70 == StringUnits("formatDuration")
Units71 == StringUnits("formatDurationParts")
Units96 == StringUnits("0")
Units99 == StringUnits("1")
Units100 == StringUnits("2")
Units101 == StringUnits("3")
Units102 == StringUnits("4")
Units103 == StringUnits("5")
Units104 == StringUnits("6")
Units115 == StringUnits("s")
Units116 == StringUnits("t")
Units357 == StringUnits("parts")
Units380 == StringUnits("tested")
Units381 == StringUnits("result")
Units382 == StringUnits("expected")
Units383 == StringUnits("nearMinute")
Units384 == StringUnits("referenceTime")
Units385 == StringUnits("detailAfterSummary")
Units386 == StringUnits("roundedTime")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units380, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units381, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units382, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units380, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units387 == <<4588, 55407, 9, 12>>
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units70, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units387, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 60900, m |-> <<>>, e |-> 0]), Str(Units115)>>), Units70)
Assignjclcod4f_7(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units381, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_6(t.s, ctx)))
Units388 == StringUnits("1 min, 1 s")
Assignjclcod4f_8(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units382, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units388)))
Statementsjclcod4f_9(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_8(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 92>>, naming |-> [naming |-> "static", sfi |-> Units383, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_10(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_11(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units383, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_10(l1.s, ctx, Str(Units383))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units389 == <<4588, 55407, 15, 12>>
Calljclcod4f_13(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units70, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units389, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 98765, m |-> <<>>, e |-> 0]), Str(Units115)>>), Units70)
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units381, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_13(t.s, ctx)))
Units390 == StringUnits("1 min, 39 s")
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units382, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units390)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 93, 185>>, naming |-> [naming |-> "static", sfi |-> Units384, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_17(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units384, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_17(l1.s, ctx, Str(Units384))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_20(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units96), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units99), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units100), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units101), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units102), Ok(e4.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(Units103), Ok(e5.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e6) THEN e6 ELSE
  LET e7 == ArrayElementResult(Val(a), Str(Units104), Ok(e6.s, Num([k |-> "int", neg |-> FALSE, i |-> 900, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e7) THEN e7 ELSE
  Ok(e7.s, 7))
Declarejclcod4f_21(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units357, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_20(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units357) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Str(Units115)>>)
Units391 == <<4588, 55407, 22, 3>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units71, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units391, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units71)
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units357) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Str(Units116)>>)
Units392 == <<4588, 55407, 23, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units71, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units392, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units71)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units381, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Units393 == StringUnits("1 min, 900 ms")
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units382, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units393)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_21(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_23(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_26(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_27(q4.s, ctx), Val(q4))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_28(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 186, 361>>, naming |-> [naming |-> "static", sfi |-> Units385, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units385, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units385))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_31(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units380, TRUE, <<>>))
Binaryjclcod4f_32(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units381, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units382, TRUE, <<>>))
Logicaljclcod4f_33(s, ctx) ==
  LET r == Unaryjclcod4f_31(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_32(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 362, 397>>, naming |-> [naming |-> "static", sfi |-> Units386, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units386, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units386))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_9(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_16(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_33(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 101, 97, 114, 77, 105, 110, 117, 116, 101>>, converted, {}, a, "nearMinute throws: ", ", at model.ts:7")
nearMinute == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 102, 101, 114, 101, 110, 99, 101, 84, 105, 109, 101>>, converted, {}, a, "referenceTime throws: ", ", at model.ts:13")
referenceTime == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 101, 116, 97, 105, 108, 65, 102, 116, 101, 114, 83, 117, 109, 109, 97, 114, 121>>, converted, {}, a, "detailAfterSummary throws: ", ", at model.ts:19")
detailAfterSummary == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 111, 117, 110, 100, 101, 100, 84, 105, 109, 101>>, converted.args)
roundedTime == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ nearMinute
        \/ referenceTime
        \/ detailAfterSummary
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 43
Units7 == StringUnits("Timecode")
Units228 == StringUnits("frameCount")
Units377 == StringUnits("tested")
Units378 == StringUnits("result")
Units379 == StringUnits("expected")
Units380 == StringUnits("copyHighFrame")
Units381 == StringUnits("copyLowFrame")
Units382 == StringUnits("copyPreservesFrameCount")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units377, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units378, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units379, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units377, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units383 == <<4588, 55407, 9, 32>>
Newjclcod4f_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units383, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 45, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 60, m |-> <<>>, e |-> 0])>>), Units7)
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Newjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units384 == <<4588, 55407, 9, 19>>
Newjclcod4f_8(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units384, Val(r), Argumentsjclcod4f_7(r.s, ctx), Units7)
Memberjclcod4f_9(s, ctx) ==
  LET r == Newjclcod4f_8(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units228), TRUE, Empty))
Units385 == <<4588, 55407, 9, 54>>
Calljclcod4f_10(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units385, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units386 == StringUnits("String")
Units387 == <<4588, 55407, 9, 12>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units386, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units387, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units386)
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units378, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_12(t.s, ctx)))
Units388 == StringUnits("45")
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units379, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units388)))
Statementsjclcod4f_15(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_13(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_14(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 113>>, naming |-> [naming |-> "static", sfi |-> Units380, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_16(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units380, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_16(l1.s, ctx, Str(Units380))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units389 == <<4588, 55407, 15, 32>>
Newjclcod4f_19(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units389, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 15, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 60, m |-> <<>>, e |-> 0])>>), Units7)
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == Newjclcod4f_19(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units390 == <<4588, 55407, 15, 19>>
Newjclcod4f_21(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units390, Val(r), Argumentsjclcod4f_20(r.s, ctx), Units7)
Memberjclcod4f_22(s, ctx) ==
  LET r == Newjclcod4f_21(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units228), TRUE, Empty))
Units391 == <<4588, 55407, 15, 54>>
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units391, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_23(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units392 == <<4588, 55407, 15, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units386, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units392, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units386)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units378, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Units393 == StringUnits("15")
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units379, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units393)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_26(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_27(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 114, 226>>, naming |-> [naming |-> "static", sfi |-> Units381, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units381, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units381))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_31(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units377, TRUE, <<>>))
Binaryjclcod4f_32(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units378, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units379, TRUE, <<>>))
Logicaljclcod4f_33(s, ctx) ==
  LET r == Unaryjclcod4f_31(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_32(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 227, 262>>, naming |-> [naming |-> "static", sfi |-> Units382, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units382, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units382))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_15(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_28(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_33(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 111, 112, 121, 72, 105, 103, 104, 70, 114, 97, 109, 101>>, converted, {})
copyHighFrame == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 111, 112, 121, 76, 111, 119, 70, 114, 97, 109, 101>>, converted, {})
copyLowFrame == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 111, 112, 121, 80, 114, 101, 115, 101, 114, 118, 101, 115, 70, 114, 97, 109, 101, 67, 111, 117, 110, 116>>, converted.args)
copyPreservesFrameCount == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ copyHighFrame
        \/ copyLowFrame
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
LoopBasejclcod4f == 0
Units1 == StringUnits("ur")
Units198 == StringUnits("gt")
Units199 == StringUnits("gte")
Units202 == StringUnits("lte")
Units270 == StringUnits("text")
Declarejclcod4f_1(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units270, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Assignjclcod4f_2(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units270, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(<<44>>)))
Units271 == StringUnits("i")
Ifjclcod4f_3(s, ctx) ==
  LET r == LocalValue(s, 3, Units271) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_2(r.s, ctx)) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_4(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units271) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units272 == StringUnits("label")
Units273 == StringUnits("charCodeAt")
Memberjclcod4f_5(s, ctx) ==
  LET r == LocalValue(s, 1, Units272) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units273), TRUE, Empty))
Units274 == <<4588, 55407, 7, 26>>
Units275 == StringUnits("label.charCodeAt")
Calljclcod4f_6(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_5(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units274, Val(c).f, Val(c).this, Argumentsjclcod4f_4(c.s, ctx), Units275)
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units276 == StringUnits("String")
Units277 == <<4588, 55407, 7, 13>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units276, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units277, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units276)
Assignjclcod4f_14(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units270, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_8(old.s, ctx)))
Statementsjclcod4f_15(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_3(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1))
Units278 == StringUnits("length")
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units272) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units278), pos)
Units279 == <<4588, 55407, 5, 29>>
Binaryjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 3, Units271) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_16(r.s, ctx, Units279))
Updatejclcod4f_18(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units271, TRUE)))
Declarejclcod4f_19(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units271, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_20(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_19([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_21(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_1(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_20(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units270)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_21(s, bodyCtx)
Units280 == StringUnits("codeUnits")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 181>>, naming |-> [naming |-> "static", sfi |-> Units280, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_22(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units280), <<>>), "FunctionDeclaration", f.v), f.v)
Units281 == StringUnits("tested")
Units282 == StringUnits("result")
Units283 == StringUnits("expected")
Units284 == StringUnits("lowerBound")
Units285 == StringUnits("upperBound")
Units286 == StringUnits("strictBound")
Units287 == StringUnits("operatorMatchesBound")
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units281, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units282, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units283, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units281, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units199), pos)
Units288 == <<4588, 55407, 18, 25>>
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == MemberValuejclcod4f_28(s, ctx, Units288) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units289 == <<4588, 55407, 18, 12>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units280, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units289, Val(c), Undefined, Argumentsjclcod4f_29(c.s, ctx), Units280)
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units282, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_30(t.s, ctx)))
Units290 == StringUnits("1587,1746,32,1576,1681,1575,32,1740,1575,32,1605,1587,1575,1608,1740")
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units283, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units290)))
Statementsjclcod4f_33(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_31(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_32(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 182, 322>>, naming |-> [naming |-> "static", sfi |-> Units284, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units284, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units284))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_37(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units202), pos)
Units291 == <<4588, 55407, 24, 25>>
Argumentsjclcod4f_38(s, ctx) ==
  LET a1 == MemberValuejclcod4f_37(s, ctx, Units291) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units292 == <<4588, 55407, 24, 12>>
Calljclcod4f_39(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units280, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units292, Val(c), Undefined, Argumentsjclcod4f_38(c.s, ctx), Units280)
Assignjclcod4f_40(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units282, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_39(t.s, ctx)))
Units293 == StringUnits("1587,1746,32,1705,1605,32,1740,1575,32,1605,1587,1575,1608,1740")
Assignjclcod4f_41(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units283, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units293)))
Statementsjclcod4f_42(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_40(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_41(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 323, 458>>, naming |-> [naming |-> "static", sfi |-> Units285, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_43(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units285, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_43(l1.s, ctx, Str(Units285))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_46(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units198), pos)
Units294 == <<4588, 55407, 30, 25>>
Argumentsjclcod4f_47(s, ctx) ==
  LET a1 == MemberValuejclcod4f_46(s, ctx, Units294) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units295 == <<4588, 55407, 30, 12>>
Calljclcod4f_48(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units280, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units295, Val(c), Undefined, Argumentsjclcod4f_47(c.s, ctx), Units280)
Assignjclcod4f_49(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units282, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_48(t.s, ctx)))
Units296 == StringUnits("1576,1681,1575")
Assignjclcod4f_50(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units283, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units296)))
Statementsjclcod4f_51(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_49(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_50(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 459, 544>>, naming |-> [naming |-> "static", sfi |-> Units286, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units286, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_52(l1.s, ctx, Str(Units286))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_54(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units281, TRUE, <<>>))
Binaryjclcod4f_55(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units282, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units283, TRUE, <<>>))
Logicaljclcod4f_56(s, ctx) ==
  LET r == Unaryjclcod4f_54(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_55(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 545, 580>>, naming |-> [naming |-> "static", sfi |-> Units287, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_57(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_58(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units287, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_57(l1.s, ctx, Str(Units287))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_33(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_42(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_51(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_56(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_17(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_15(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_18(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 111, 119, 101, 114, 66, 111, 117, 110, 100>>, converted, {})
lowerBound == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<117, 112, 112, 101, 114, 66, 111, 117, 110, 100>>, converted, {})
upperBound == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 116, 114, 105, 99, 116, 66, 111, 117, 110, 100>>, converted, {})
strictBound == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<111, 112, 101, 114, 97, 116, 111, 114, 77, 97, 116, 99, 104, 101, 115, 66, 111, 117, 110, 100>>, converted.args)
operatorMatchesBound == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ lowerBound
        \/ upperBound
        \/ strictBound
Spec == /\ Init
        /\ [][Next]_vars
====
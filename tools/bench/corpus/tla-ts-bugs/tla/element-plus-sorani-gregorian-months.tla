---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
LoopBasejclcod4f == 0
Units26 == StringUnits("sun")
Units27 == <<1740, 1749, 1705, 1588, 1749, 1605, 1605, 1749>>
Units34 == StringUnits("jan")
Units83 == StringUnits("month1")
Units96 == StringUnits("weeksFull")
Units97 == StringUnits("months")
Units210 == StringUnits("datepicker")
Units233 == StringUnits("ckb")
Units234 == StringUnits("el")
Units236 == StringUnits("units")
Units237 == StringUnits("tested")
Units238 == StringUnits("result")
Units239 == StringUnits("expected")
Units240 == StringUnits("januaryHeader")
Units241 == StringUnits("januaryCell")
Units242 == StringUnits("sundayHeader")
Units243 == StringUnits("labelsMatchCalendar")
Units244 == StringUnits("encoded")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units244, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units245 == StringUnits("i")
Binaryjclcod4f_3(s, ctx) ==
  LET r == LocalValue(s, 3, Units245) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Assignjclcod4f_4(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units244, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(<<32>>)))
Ifjclcod4f_5(s, ctx) ==
  LET r == Binaryjclcod4f_3(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_4(r.s, ctx)) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_6(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units245) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units246 == StringUnits("text")
Units247 == StringUnits("charCodeAt")
Memberjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 1, Units246) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units247), TRUE, Empty))
Units248 == <<4588, 55407, 7, 28>>
Units249 == StringUnits("text.charCodeAt")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units248, Val(c).f, Val(c).this, Argumentsjclcod4f_6(c.s, ctx), Units249)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units250 == StringUnits("String")
Units251 == <<4588, 55407, 7, 16>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units250, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units251, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units250)
Assignjclcod4f_16(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units244, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_10(old.s, ctx)))
Statementsjclcod4f_17(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_16(q1.s, ctx), Val(q1))
Units252 == StringUnits("length")
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units246) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units252), pos)
Units253 == <<4588, 55407, 5, 28>>
Binaryjclcod4f_19(s, ctx) ==
  LET r == LocalValue(s, 3, Units245) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_18(r.s, ctx, Units253))
Updatejclcod4f_20(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units245, TRUE)))
Declarejclcod4f_21(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units245, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_22(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_21([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_23(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_2(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_22(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units244)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_23(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 179>>, naming |-> [naming |-> "static", sfi |-> Units236, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_24(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units236, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_24(l1.s, ctx, Str(Units236))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units237, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units238, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units239, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units237, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units233, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units234), pos)
Units254 == <<4588, 55407, 18, 22>>
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units254) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units210), pos)
Units255 == <<4588, 55407, 18, 25>>
MemberValuejclcod4f_32(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_31(s, ctx, Units255) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units83), pos)
Units256 == <<4588, 55407, 18, 36>>
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == MemberValuejclcod4f_32(s, ctx, Units256) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units257 == <<4588, 55407, 18, 12>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units236, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units257, Val(c), Undefined, Argumentsjclcod4f_33(c.s, ctx), Units236)
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units238, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_34(t.s, ctx)))
Units258 == <<4588, 55407, 19, 14>>
Units259 == <<1705, 1575, 1606, 1608, 1608, 1606, 1740, 32, 1583, 1608, 1608, 1749, 1605>>
Calljclcod4f_36(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units236, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units258, Val(c), Undefined, Ok(c.s, <<Str(Units259)>>), Units236)
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units239, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_36(t.s, ctx)))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_29(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_35(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_37(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 180, 286>>, naming |-> [naming |-> "static", sfi |-> Units240, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units240, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units240))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units260 == <<4588, 55407, 24, 22>>
MemberValuejclcod4f_43(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units260) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units210), pos)
Units261 == <<4588, 55407, 24, 25>>
MemberValuejclcod4f_44(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_43(s, ctx, Units261) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units97), pos)
Units262 == <<4588, 55407, 24, 36>>
MemberValuejclcod4f_45(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_44(s, ctx, Units262) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units34), pos)
Units263 == <<4588, 55407, 24, 43>>
Argumentsjclcod4f_46(s, ctx) ==
  LET a1 == MemberValuejclcod4f_45(s, ctx, Units263) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units264 == <<4588, 55407, 24, 12>>
Calljclcod4f_47(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units236, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units264, Val(c), Undefined, Argumentsjclcod4f_46(c.s, ctx), Units236)
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units238, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_47(t.s, ctx)))
Units265 == <<4588, 55407, 25, 14>>
Calljclcod4f_49(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units236, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units265, Val(c), Undefined, Ok(c.s, <<Str(Units259)>>), Units236)
Assignjclcod4f_50(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units239, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_49(t.s, ctx)))
Statementsjclcod4f_51(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_29(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_48(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_50(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 287, 397>>, naming |-> [naming |-> "static", sfi |-> Units241, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units241, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_52(l1.s, ctx, Str(Units241))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units266 == <<4588, 55407, 30, 22>>
MemberValuejclcod4f_56(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units266) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units210), pos)
Units267 == <<4588, 55407, 30, 25>>
MemberValuejclcod4f_57(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_56(s, ctx, Units267) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units96), pos)
Units268 == <<4588, 55407, 30, 36>>
MemberValuejclcod4f_58(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_57(s, ctx, Units268) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units26), pos)
Units269 == <<4588, 55407, 30, 46>>
Argumentsjclcod4f_59(s, ctx) ==
  LET a1 == MemberValuejclcod4f_58(s, ctx, Units269) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units270 == <<4588, 55407, 30, 12>>
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units236, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units270, Val(c), Undefined, Argumentsjclcod4f_59(c.s, ctx), Units236)
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units238, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_60(t.s, ctx)))
Units271 == <<4588, 55407, 31, 14>>
Calljclcod4f_62(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units236, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units271, Val(c), Undefined, Ok(c.s, <<Str(Units27)>>), Units236)
Assignjclcod4f_63(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units239, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_62(t.s, ctx)))
Statementsjclcod4f_64(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_29(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_61(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_63(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 398, 506>>, naming |-> [naming |-> "static", sfi |-> Units242, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_65(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_66(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units242, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_65(l1.s, ctx, Str(Units242))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_67(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units237, TRUE, <<>>))
Binaryjclcod4f_68(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units238, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units239, TRUE, <<>>))
Logicaljclcod4f_69(s, ctx) ==
  LET r == Unaryjclcod4f_67(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_68(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 507, 542>>, naming |-> [naming |-> "static", sfi |-> Units243, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_70(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_71(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units243, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_70(l1.s, ctx, Str(Units243))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_38(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_51(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_64(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_69(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_19(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_17(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_20(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<106, 97, 110, 117, 97, 114, 121, 72, 101, 97, 100, 101, 114>>, converted, {})
januaryHeader == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<106, 97, 110, 117, 97, 114, 121, 67, 101, 108, 108>>, converted, {})
januaryCell == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 117, 110, 100, 97, 121, 72, 101, 97, 100, 101, 114>>, converted, {})
sundayHeader == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 97, 98, 101, 108, 115, 77, 97, 116, 99, 104, 67, 97, 108, 101, 110, 100, 97, 114>>, converted.args)
labelsMatchCalendar == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ januaryHeader
        \/ januaryCell
        \/ sundayHeader
Spec == /\ Init
        /\ [][Next]_vars
====
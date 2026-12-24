---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
LoopBasejclcod4f == 0
Units59 == StringUnits("monthTablePrompt")
Units85 == StringUnits("nextMonth")
Units219 == StringUnits("datepicker")
Units242 == StringUnits("te")
Units243 == StringUnits("el")
Units245 == StringUnits("value")
Declarejclcod4f_1(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units245, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units246 == StringUnits("index")
Binaryjclcod4f_2(s, ctx) ==
  LET r == LocalValue(s, 3, Units246) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Assignjclcod4f_3(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units245, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(<<44>>)))
Ifjclcod4f_4(s, ctx) ==
  LET r == Binaryjclcod4f_2(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_3(r.s, ctx)) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units246) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units247 == StringUnits("text")
Units248 == StringUnits("charCodeAt")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units247) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units248), TRUE, Empty))
Units249 == <<4588, 55407, 6, 26>>
Units250 == StringUnits("text.charCodeAt")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units249, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx), Units250)
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units251 == StringUnits("String")
Units252 == <<4588, 55407, 6, 14>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units251, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units252, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units251)
Assignjclcod4f_15(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units245, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_9(old.s, ctx)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_15(q1.s, ctx), Val(q1))
Units253 == StringUnits("length")
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units247) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units253), pos)
Units254 == <<4588, 55407, 4, 36>>
Binaryjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 3, Units246) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_17(r.s, ctx, Units254))
Updatejclcod4f_19(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units246, TRUE)))
Declarejclcod4f_20(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units246, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_21(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_20([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_1(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_21(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units245)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
Units255 == StringUnits("units")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 202>>, naming |-> [naming |-> "static", sfi |-> Units255, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_23(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units255), <<>>), "FunctionDeclaration", f.v), f.v)
Units256 == StringUnits("tested")
Units257 == StringUnits("result")
Units258 == StringUnits("expected")
Units259 == StringUnits("monthGrid")
Units260 == StringUnits("monthForward")
Units261 == StringUnits("matchesCalendarControl")
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units256, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units257, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units258, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units256, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units242, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units243), pos)
Units262 == <<4588, 55407, 17, 21>>
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units262) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units219), pos)
Units263 == <<4588, 55407, 17, 24>>
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units263) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units59), pos)
Units264 == <<4588, 55407, 17, 35>>
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == MemberValuejclcod4f_31(s, ctx, Units264) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units265 == <<4588, 55407, 17, 12>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units255, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units265, Val(c), Undefined, Argumentsjclcod4f_32(c.s, ctx), Units255)
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units257, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_33(t.s, ctx)))
Units266 == StringUnits("3112,3142,3122,3112,3137,32,3086,3074,3098,3137,3093,3147,3125,3105,3134,3112,3135,3093,3135,32,3116,3134,3107,3074,32,3093,3136,3122,3137,32,3118,3120,3135,3119,3137,32,3086,3074,3103,3120,3149,32,3081,3114,3119,3147,3095,3135,3074,3098,3074,3105,3135")
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units258, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units266)))
Statementsjclcod4f_36(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_34(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_35(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 203, 550>>, naming |-> [naming |-> "static", sfi |-> Units259, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_37(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_38(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units259, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_37(l1.s, ctx, Str(Units259))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units267 == <<4588, 55407, 23, 21>>
MemberValuejclcod4f_41(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units267) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units219), pos)
Units268 == <<4588, 55407, 23, 24>>
MemberValuejclcod4f_42(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_41(s, ctx, Units268) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units85), pos)
Units269 == <<4588, 55407, 23, 35>>
Argumentsjclcod4f_43(s, ctx) ==
  LET a1 == MemberValuejclcod4f_42(s, ctx, Units269) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units270 == <<4588, 55407, 23, 12>>
Calljclcod4f_44(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units255, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units270, Val(c), Undefined, Argumentsjclcod4f_43(c.s, ctx), Units255)
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units257, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_44(t.s, ctx)))
Units271 == StringUnits("3108,3110,3137,3114,3120,3135,32,3112,3142,3122")
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units258, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units271)))
Statementsjclcod4f_47(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_45(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_46(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 551, 686>>, naming |-> [naming |-> "static", sfi |-> Units260, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units260, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units260))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_50(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units256, TRUE, <<>>))
Binaryjclcod4f_51(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units257, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units258, TRUE, <<>>))
Logicaljclcod4f_52(s, ctx) ==
  LET r == Unaryjclcod4f_50(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_51(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 687, 722>>, naming |-> [naming |-> "static", sfi |-> Units261, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_53(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_54(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units261, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_53(l1.s, ctx, Str(Units261))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_36(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_47(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_52(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_18(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_16(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_19(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 111, 110, 116, 104, 71, 114, 105, 100>>, converted, {})
monthGrid == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 111, 110, 116, 104, 70, 111, 114, 119, 97, 114, 100>>, converted, {})
monthForward == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 97, 116, 99, 104, 101, 115, 67, 97, 108, 101, 110, 100, 97, 114, 67, 111, 110, 116, 114, 111, 108>>, converted.args)
matchesCalendarControl == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ monthGrid
        \/ monthForward
Spec == /\ Init
        /\ [][Next]_vars
====
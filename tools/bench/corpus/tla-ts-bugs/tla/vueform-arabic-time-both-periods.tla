---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1
LoopBasejclcod4f == 0
Units85 == StringUnits("code")
Units177 == StringUnits("datetimeSeconds12")
Units187 == StringUnits("time24")
Units188 == StringUnits("HH:mm")
Units189 == StringUnits("time12")
Units447 == StringUnits("dateFormats")
Units589 == StringUnits("vueform")
Units592 == StringUnits("visible")
Units593 == StringUnits("tested")
Units594 == StringUnits("result")
Units595 == StringUnits("expected")
Units596 == StringUnits("twelveHour")
Units597 == StringUnits("withSeconds")
Units598 == StringUnits("twentyFourHour")
Units599 == StringUnits("clockFormatMatchesMode")
Units600 == StringUnits("output")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units600, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units601 == StringUnits("i")
Argumentsjclcod4f_3(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units601) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units602 == StringUnits("text")
Units603 == StringUnits("charCodeAt")
Memberjclcod4f_4(s, ctx) ==
  LET r == LocalValue(s, 1, Units602) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units603), TRUE, Empty))
Units604 == <<4588, 55407, 6, 23>>
Units605 == StringUnits("text.charCodeAt")
Calljclcod4f_5(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_4(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units604, Val(c).f, Val(c).this, Argumentsjclcod4f_3(c.s, ctx), Units605)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units85, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_5(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 4, Units85) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 128, m |-> <<>>, e |-> 0])))
Memberjclcod4f_8(s, ctx) ==
  LET r == LocalValue(s, 1, Units602) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, LocalValue(r.s, 3, Units601))
Binaryjclcod4f_9(s, ctx) ==
  LET r == Ok(s, Str(<<91>>)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 4, Units85))
Binaryjclcod4f_10(s, ctx) ==
  LET r == Binaryjclcod4f_9(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(<<93>>)))
Conditionaljclcod4f_11(s, ctx) ==
  LET r == Binaryjclcod4f_7(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Memberjclcod4f_8(r.s, ctx)) ELSE Binaryjclcod4f_10(r.s, ctx)
Assignjclcod4f_17(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units600, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Conditionaljclcod4f_11(old.s, ctx))
Statementsjclcod4f_18(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_17(q1.s, ctx), Val(q1))
Declarationsjclcod4f_19(s, ctx) ==
  LET b1 == [s EXCEPT !.frame[4] = Empty] IN
  b1
Blockjclcod4f_20(s, ctx) ==
  Statementsjclcod4f_18(Declarationsjclcod4f_19(s, ctx), ctx)
Units606 == StringUnits("length")
MemberValuejclcod4f_21(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units602) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units606), pos)
Units607 == <<4588, 55407, 5, 28>>
Binaryjclcod4f_22(s, ctx) ==
  LET r == LocalValue(s, 3, Units601) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_21(r.s, ctx, Units607))
Updatejclcod4f_23(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units601, TRUE)))
Declarejclcod4f_24(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units601, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_25(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_24([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_26(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_2(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_25(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units600)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_26(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 187>>, naming |-> [naming |-> "static", sfi |-> Units592, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_27(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units592, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_27(l1.s, ctx, Str(Units592))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units593, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units594, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units595, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units593, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units608 == StringUnits("ar")
MemberValuejclcod4f_33(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units608, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units589), pos)
Units609 == <<4588, 55407, 18, 23>>
MemberValuejclcod4f_34(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_33(s, ctx, Units609) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units447), pos)
Units610 == <<4588, 55407, 18, 31>>
MemberValuejclcod4f_35(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_34(s, ctx, Units610) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units189), pos)
Units611 == <<4588, 55407, 18, 43>>
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == MemberValuejclcod4f_35(s, ctx, Units611) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units612 == <<4588, 55407, 18, 12>>
Calljclcod4f_37(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units592, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units612, Val(c), Undefined, Argumentsjclcod4f_36(c.s, ctx), Units592)
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units594, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_37(t.s, ctx)))
Units613 == <<4588, 55407, 19, 14>>
Units614 == StringUnits("hh:mm a")
Calljclcod4f_39(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units592, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units613, Val(c), Undefined, Ok(c.s, <<Str(Units614)>>), Units592)
Assignjclcod4f_40(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units595, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_39(t.s, ctx)))
Statementsjclcod4f_41(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_32(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_38(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_40(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 188, 297>>, naming |-> [naming |-> "static", sfi |-> Units596, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units596, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units596))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units615 == <<4588, 55407, 24, 23>>
MemberValuejclcod4f_46(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_33(s, ctx, Units615) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units447), pos)
Units616 == <<4588, 55407, 24, 31>>
MemberValuejclcod4f_47(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_46(s, ctx, Units616) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units177), pos)
Units617 == <<4588, 55407, 24, 43>>
Argumentsjclcod4f_48(s, ctx) ==
  LET a1 == MemberValuejclcod4f_47(s, ctx, Units617) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units618 == <<4588, 55407, 24, 12>>
Calljclcod4f_49(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units592, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units618, Val(c), Undefined, Argumentsjclcod4f_48(c.s, ctx), Units592)
Assignjclcod4f_50(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units594, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_49(t.s, ctx)))
Units619 == <<4588, 55407, 25, 14>>
Units620 == StringUnits("YYYY-MM-DD hh:mm:ss a")
Calljclcod4f_51(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units592, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units619, Val(c), Undefined, Ok(c.s, <<Str(Units620)>>), Units592)
Assignjclcod4f_52(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units595, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_51(t.s, ctx)))
Statementsjclcod4f_53(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_32(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_50(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_52(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 298, 432>>, naming |-> [naming |-> "static", sfi |-> Units597, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_54(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_55(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units597, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_54(l1.s, ctx, Str(Units597))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units621 == <<4588, 55407, 30, 23>>
MemberValuejclcod4f_58(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_33(s, ctx, Units621) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units447), pos)
Units622 == <<4588, 55407, 30, 31>>
MemberValuejclcod4f_59(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_58(s, ctx, Units622) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units187), pos)
Units623 == <<4588, 55407, 30, 43>>
Argumentsjclcod4f_60(s, ctx) ==
  LET a1 == MemberValuejclcod4f_59(s, ctx, Units623) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units624 == <<4588, 55407, 30, 12>>
Calljclcod4f_61(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units592, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units624, Val(c), Undefined, Argumentsjclcod4f_60(c.s, ctx), Units592)
Assignjclcod4f_62(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units594, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_61(t.s, ctx)))
Units625 == <<4588, 55407, 31, 14>>
Calljclcod4f_63(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units592, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units625, Val(c), Undefined, Ok(c.s, <<Str(Units188)>>), Units592)
Assignjclcod4f_64(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units595, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_63(t.s, ctx)))
Statementsjclcod4f_65(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_32(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_62(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_64(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 433, 540>>, naming |-> [naming |-> "static", sfi |-> Units598, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_66(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_67(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units598, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_66(l1.s, ctx, Str(Units598))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_68(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units593, TRUE, <<>>))
Binaryjclcod4f_69(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units594, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units595, TRUE, <<>>))
Logicaljclcod4f_70(s, ctx) ==
  LET r == Unaryjclcod4f_68(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_69(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 541, 576>>, naming |-> [naming |-> "static", sfi |-> Units599, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_71(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_72(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units599, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_71(l1.s, ctx, Str(Units599))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_41(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_53(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_65(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_70(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_22(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Blockjclcod4f_20(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_23(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 119, 101, 108, 118, 101, 72, 111, 117, 114>>, converted, {})
twelveHour == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<119, 105, 116, 104, 83, 101, 99, 111, 110, 100, 115>>, converted, {})
withSeconds == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 119, 101, 110, 116, 121, 70, 111, 117, 114, 72, 111, 117, 114>>, converted, {})
twentyFourHour == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 108, 111, 99, 107, 70, 111, 114, 109, 97, 116, 77, 97, 116, 99, 104, 101, 115, 77, 111, 100, 101>>, converted.args)
clockFormatMatchesMode == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ twelveHour
        \/ withSeconds
        \/ twentyFourHour
Spec == /\ Init
        /\ [][Next]_vars
====
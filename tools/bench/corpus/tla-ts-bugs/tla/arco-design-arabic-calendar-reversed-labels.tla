---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 72
LoopBasejclcod4f == 1
Units15 == StringUnits("Calendar")
Units94 == StringUnits("String")
Units97 == StringUnits("length")
Units114 == StringUnits("i")
Units132 == StringUnits("month")
Units172 == StringUnits("week")
Units203 == StringUnits("locale")
Units635 == StringUnits("January")
Units657 == <<1610, 1606, 1575, 1610, 1585>>
Units658 == StringUnits("long")
Units659 == StringUnits("short")
Units660 == StringUnits("monday")
Units670 == StringUnits("saturday")
Units671 == <<1575, 1604, 1587, 1576, 1578>>
Units787 == StringUnits("DatePicker")
Units800 == StringUnits("encoded")
Declarejclcod4f_1(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units800, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units801 == StringUnits(" ")
Assignjclcod4f_2(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units800, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(Units801)))
Ifjclcod4f_3(s, ctx) ==
  LET r == LocalValue(s, 3, Units114) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_2(r.s, ctx)) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_4(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units114) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units802 == StringUnits("text")
Units803 == StringUnits("charCodeAt")
Memberjclcod4f_5(s, ctx) ==
  LET r == LocalValue(s, 1, Units802) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units803), TRUE, Empty))
Units804 == <<4588, 55407, 7, 28>>
Units805 == StringUnits("text.charCodeAt")
Calljclcod4f_6(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_5(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units804, Val(c).f, Val(c).this, Argumentsjclcod4f_4(c.s, ctx), Units805)
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units806 == <<4588, 55407, 7, 16>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units806, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units94)
Assignjclcod4f_14(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units800, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_8(old.s, ctx)))
Statementsjclcod4f_15(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_3(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1))
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units802) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units97), pos)
Units807 == <<4588, 55407, 5, 28>>
Binaryjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 3, Units114) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_16(r.s, ctx, Units807))
Updatejclcod4f_18(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units114, TRUE)))
Declarejclcod4f_19(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units114, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_20(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_19([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_21(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_1(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_20(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units800)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_21(s, bodyCtx)
Units808 == StringUnits("units")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 186>>, naming |-> [naming |-> "static", sfi |-> Units808, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_22(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units808), <<>>), "FunctionDeclaration", f.v), f.v)
Units809 == StringUnits("tested")
Units810 == StringUnits("result")
Units811 == StringUnits("expected")
Units812 == StringUnits("january")
Units813 == StringUnits("calendarLabelMatchesKey")
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units809, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units810, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units811, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units809, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units203, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units15), pos)
Units814 == <<4588, 55407, 18, 25>>
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units814) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units132), pos)
Units815 == <<4588, 55407, 18, 34>>
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units815) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units658), pos)
Units816 == <<4588, 55407, 18, 40>>
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units816) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units635), pos)
Units817 == <<4588, 55407, 18, 45>>
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == MemberValuejclcod4f_31(s, ctx, Units817) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units818 == <<4588, 55407, 18, 12>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units808, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units818, Val(c), Undefined, Argumentsjclcod4f_32(c.s, ctx), Units808)
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units810, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_33(t.s, ctx)))
Units819 == <<4588, 55407, 19, 14>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units808, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units819, Val(c), Undefined, Ok(c.s, <<Str(Units657)>>), Units808)
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units811, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Statementsjclcod4f_37(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_34(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_36(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 187, 295>>, naming |-> [naming |-> "static", sfi |-> Units812, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units812, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units812))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_41(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units203, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units787), pos)
Units820 == <<4588, 55407, 24, 25>>
MemberValuejclcod4f_42(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_41(s, ctx, Units820) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units15), pos)
Units821 == <<4588, 55407, 24, 36>>
MemberValuejclcod4f_43(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_42(s, ctx, Units821) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units172), pos)
Units822 == <<4588, 55407, 24, 45>>
MemberValuejclcod4f_44(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_43(s, ctx, Units822) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units659), pos)
Units823 == <<4588, 55407, 24, 50>>
MemberValuejclcod4f_45(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_44(s, ctx, Units823) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units660), pos)
Units824 == <<4588, 55407, 24, 56>>
Argumentsjclcod4f_46(s, ctx) ==
  LET a1 == MemberValuejclcod4f_45(s, ctx, Units824) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units825 == <<4588, 55407, 24, 12>>
Calljclcod4f_47(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units808, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units825, Val(c), Undefined, Argumentsjclcod4f_46(c.s, ctx), Units808)
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units810, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_47(t.s, ctx)))
Units826 == <<4588, 55407, 25, 14>>
Units827 == <<1575, 1604, 1575, 1579, 1606, 1610, 1606>>
Calljclcod4f_49(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units808, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units826, Val(c), Undefined, Ok(c.s, <<Str(Units827)>>), Units808)
Assignjclcod4f_50(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units811, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_49(t.s, ctx)))
Statementsjclcod4f_51(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_48(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_50(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 296, 416>>, naming |-> [naming |-> "static", sfi |-> Units660, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units660, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_52(l1.s, ctx, Str(Units660))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units828 == <<4588, 55407, 30, 25>>
MemberValuejclcod4f_56(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units828) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units172), pos)
Units829 == <<4588, 55407, 30, 34>>
MemberValuejclcod4f_57(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_56(s, ctx, Units829) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units658), pos)
Units830 == <<4588, 55407, 30, 39>>
MemberValuejclcod4f_58(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_57(s, ctx, Units830) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units670), pos)
Units831 == <<4588, 55407, 30, 44>>
Argumentsjclcod4f_59(s, ctx) ==
  LET a1 == MemberValuejclcod4f_58(s, ctx, Units831) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units832 == <<4588, 55407, 30, 12>>
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units808, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units832, Val(c), Undefined, Argumentsjclcod4f_59(c.s, ctx), Units808)
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units810, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_60(t.s, ctx)))
Units833 == <<4588, 55407, 31, 14>>
Calljclcod4f_62(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units808, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units833, Val(c), Undefined, Ok(c.s, <<Str(Units671)>>), Units808)
Assignjclcod4f_63(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units811, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_62(t.s, ctx)))
Statementsjclcod4f_64(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_61(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_63(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 417, 525>>, naming |-> [naming |-> "static", sfi |-> Units670, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_65(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_66(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units670, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_65(l1.s, ctx, Str(Units670))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_67(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units809, TRUE, <<>>))
Binaryjclcod4f_68(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units810, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units811, TRUE, <<>>))
Logicaljclcod4f_69(s, ctx) ==
  LET r == Unaryjclcod4f_67(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_68(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 526, 561>>, naming |-> [naming |-> "static", sfi |-> Units813, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_70(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_71(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units813, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_70(l1.s, ctx, Str(Units813))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_37(i.s, i.ctx)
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
  LET r == Binaryjclcod4f_17(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_15(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_18(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<106, 97, 110, 117, 97, 114, 121>>, converted, {})
january == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 111, 110, 100, 97, 121>>, converted, {})
monday == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 97, 116, 117, 114, 100, 97, 121>>, converted, {})
saturday == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 97, 108, 101, 110, 100, 97, 114, 76, 97, 98, 101, 108, 77, 97, 116, 99, 104, 101, 115, 75, 101, 121>>, converted.args)
calendarLabelMatchesKey == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ january
        \/ monday
        \/ saturday
Spec == /\ Init
        /\ [][Next]_vars
====
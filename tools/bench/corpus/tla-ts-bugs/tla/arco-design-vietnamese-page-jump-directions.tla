---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 67
LoopBasejclcod4f == 1
Units94 == StringUnits("String")
Units97 == StringUnits("length")
Units114 == StringUnits("i")
Units163 == StringUnits("replace")
Units203 == StringUnits("locale")
Units531 == StringUnits("5")
Units718 == StringUnits("next")
Units719 == <<84, 114, 97, 110, 103, 32, 116, 105, 7871, 112, 32, 116, 104, 101, 111>>
Units722 == StringUnits("prevSomePages")
Units724 == StringUnits("nextSomePages")
Units787 == StringUnits("Pagination")
Units796 == StringUnits("encoded")
Declarejclcod4f_1(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units796, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units797 == StringUnits(" ")
Assignjclcod4f_2(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units796, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(Units797)))
Ifjclcod4f_3(s, ctx) ==
  LET r == LocalValue(s, 3, Units114) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_2(r.s, ctx)) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_4(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units114) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units798 == StringUnits("text")
Units799 == StringUnits("charCodeAt")
Memberjclcod4f_5(s, ctx) ==
  LET r == LocalValue(s, 1, Units798) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units799), TRUE, Empty))
Units800 == <<4588, 55407, 7, 28>>
Units801 == StringUnits("text.charCodeAt")
Calljclcod4f_6(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_5(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units800, Val(c).f, Val(c).this, Argumentsjclcod4f_4(c.s, ctx), Units801)
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units802 == <<4588, 55407, 7, 16>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units802, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units94)
Assignjclcod4f_14(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units796, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_8(old.s, ctx)))
Statementsjclcod4f_15(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_3(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1))
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units798) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units97), pos)
Units803 == <<4588, 55407, 5, 28>>
Binaryjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 3, Units114) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_16(r.s, ctx, Units803))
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
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units796)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_21(s, bodyCtx)
Units804 == StringUnits("units")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 186>>, naming |-> [naming |-> "static", sfi |-> Units804, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_22(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units804), <<>>), "FunctionDeclaration", f.v), f.v)
Units805 == StringUnits("tested")
Units806 == StringUnits("result")
Units807 == StringUnits("expected")
Units808 == StringUnits("forwardFive")
Units809 == StringUnits("backFive")
Units810 == StringUnits("nextPage")
Units811 == StringUnits("labelMatchesDirection")
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units805, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units806, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units807, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units805, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units203, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units787), pos)
Units812 == <<4588, 55407, 18, 25>>
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units812) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units724), pos)
Units813 == <<4588, 55407, 18, 36>>
Memberjclcod4f_30(s, ctx) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units813) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units163), TRUE, Empty))
Units814 == <<4588, 55407, 18, 50>>
Units815 == StringUnits("{0}")
Units816 == StringUnits("locale.Pagination.nextSomePages.replace")
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units814, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units815), Str(Units531)>>), Units816)
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units817 == <<4588, 55407, 18, 12>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units804, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units817, Val(c), Undefined, Argumentsjclcod4f_32(c.s, ctx), Units804)
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units806, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_33(t.s, ctx)))
Units818 == <<4588, 55407, 19, 14>>
Units819 == <<67, 104, 117, 121, 7875, 110, 32, 116, 105, 7871, 112, 32, 53, 32, 116, 114, 97, 110, 103>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units804, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units818, Val(c), Undefined, Ok(c.s, <<Str(Units819)>>), Units804)
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units807, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Statementsjclcod4f_37(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_34(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_36(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 187, 326>>, naming |-> [naming |-> "static", sfi |-> Units808, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units808, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units808))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units820 == <<4588, 55407, 24, 25>>
MemberValuejclcod4f_42(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units820) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units722), pos)
Units821 == <<4588, 55407, 24, 36>>
Memberjclcod4f_43(s, ctx) ==
  LET r == MemberValuejclcod4f_42(s, ctx, Units821) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units163), TRUE, Empty))
Units822 == <<4588, 55407, 24, 50>>
Units823 == StringUnits("locale.Pagination.prevSomePages.replace")
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_43(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units822, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units815), Str(Units531)>>), Units823)
Argumentsjclcod4f_45(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_44(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units824 == <<4588, 55407, 24, 12>>
Calljclcod4f_46(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units804, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units824, Val(c), Undefined, Argumentsjclcod4f_45(c.s, ctx), Units804)
Assignjclcod4f_47(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units806, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_46(t.s, ctx)))
Units825 == <<4588, 55407, 25, 14>>
Units826 == <<81, 117, 97, 121, 32, 108, 7841, 105, 32, 53, 32, 116, 114, 97, 110, 103>>
Calljclcod4f_48(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units804, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units825, Val(c), Undefined, Ok(c.s, <<Str(Units826)>>), Units804)
Assignjclcod4f_49(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units807, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_48(t.s, ctx)))
Statementsjclcod4f_50(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_47(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_49(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 327, 463>>, naming |-> [naming |-> "static", sfi |-> Units809, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units809, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units809))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units827 == <<4588, 55407, 30, 25>>
MemberValuejclcod4f_55(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units827) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units718), pos)
Units828 == <<4588, 55407, 30, 36>>
Argumentsjclcod4f_56(s, ctx) ==
  LET a1 == MemberValuejclcod4f_55(s, ctx, Units828) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units829 == <<4588, 55407, 30, 12>>
Calljclcod4f_57(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units804, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units829, Val(c), Undefined, Argumentsjclcod4f_56(c.s, ctx), Units804)
Assignjclcod4f_58(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units806, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_57(t.s, ctx)))
Units830 == <<4588, 55407, 31, 14>>
Calljclcod4f_59(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units804, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units830, Val(c), Undefined, Ok(c.s, <<Str(Units719)>>), Units804)
Assignjclcod4f_60(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units807, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_59(t.s, ctx)))
Statementsjclcod4f_61(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_58(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_60(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 464, 570>>, naming |-> [naming |-> "static", sfi |-> Units810, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units810, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units810))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_64(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units805, TRUE, <<>>))
Binaryjclcod4f_65(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units806, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units807, TRUE, <<>>))
Logicaljclcod4f_66(s, ctx) ==
  LET r == Unaryjclcod4f_64(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_65(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 571, 606>>, naming |-> [naming |-> "static", sfi |-> Units811, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_67(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_68(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units811, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_67(l1.s, ctx, Str(Units811))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_37(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_50(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_61(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_66(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_17(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_15(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_18(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 111, 114, 119, 97, 114, 100, 70, 105, 118, 101>>, converted, {})
forwardFive == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<98, 97, 99, 107, 70, 105, 118, 101>>, converted, {})
backFive == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 101, 120, 116, 80, 97, 103, 101>>, converted, {})
nextPage == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 97, 98, 101, 108, 77, 97, 116, 99, 104, 101, 115, 68, 105, 114, 101, 99, 116, 105, 111, 110>>, converted.args)
labelMatchesDirection == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ forwardFive
        \/ backFive
        \/ nextPage
Spec == /\ Init
        /\ [][Next]_vars
====
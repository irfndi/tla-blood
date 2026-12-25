---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 18
LoopBasejclcod4f == 2
Units3 == StringUnits("length")
Units11 == StringUnits("String")
Units166 == StringUnits("locale")
Units221 == StringUnits("result")
Units320 == <<3605, 3640, 3621, 3634, 3588, 3617>>
Units321 == <<3614, 3620, 3624, 3592, 3636, 3585, 3634, 3618, 3609>>
Units322 == <<3608, 3633, 3609, 3623, 3634, 3588, 3617>>
Units356 == StringUnits("i")
Units466 == StringUnits("months")
Units658 == StringUnits("DatePicker")
Units684 == StringUnits("encoded")
Declarejclcod4f_1(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units684, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Assignjclcod4f_2(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units684, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(<<32>>)))
Ifjclcod4f_3(s, ctx) ==
  LET r == LocalValue(s, 3, Units356) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_2(r.s, ctx)) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_4(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units356) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units685 == StringUnits("text")
Units686 == StringUnits("charCodeAt")
Memberjclcod4f_5(s, ctx) ==
  LET r == LocalValue(s, 1, Units685) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units686), TRUE, Empty))
Units687 == <<4588, 55407, 7, 28>>
Units688 == StringUnits("text.charCodeAt")
Calljclcod4f_6(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_5(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units687, Val(c).f, Val(c).this, Argumentsjclcod4f_4(c.s, ctx), Units688)
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units689 == <<4588, 55407, 7, 16>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units11, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units689, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units11)
Assignjclcod4f_14(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units684, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_8(old.s, ctx)))
Statementsjclcod4f_15(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_3(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1))
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units685) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units3), pos)
Units690 == <<4588, 55407, 5, 28>>
Binaryjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 3, Units356) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_16(r.s, ctx, Units690))
Updatejclcod4f_18(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units356, TRUE)))
Declarejclcod4f_19(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units356, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_20(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_19([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_21(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_1(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_20(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units684)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_21(s, bodyCtx)
Units691 == StringUnits("units")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 186>>, naming |-> [naming |-> "static", sfi |-> Units691, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_22(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units691), <<>>), "FunctionDeclaration", f.v), f.v)
Units692 == StringUnits("tested")
Units693 == StringUnits("expected")
Units694 == StringUnits("november")
Units695 == StringUnits("december")
Units696 == StringUnits("october")
Units697 == StringUnits("monthLabelMatchesNumber")
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units692, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units221, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units693, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units692, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units166, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units658), pos)
Units698 == <<4588, 55407, 18, 25>>
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units698) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units466), pos)
Units699 == <<4588, 55407, 18, 36>>
Memberjclcod4f_30(s, ctx) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units699) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 11, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_31(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units700 == <<4588, 55407, 18, 12>>
Calljclcod4f_32(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units691, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units700, Val(c), Undefined, Argumentsjclcod4f_31(c.s, ctx), Units691)
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units221, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_32(t.s, ctx)))
Units701 == <<4588, 55407, 19, 14>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units691, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units701, Val(c), Undefined, Ok(c.s, <<Str(Units321)>>), Units691)
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units693, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_34(t.s, ctx)))
Statementsjclcod4f_36(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_33(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_35(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 187, 293>>, naming |-> [naming |-> "static", sfi |-> Units694, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_37(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_38(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units694, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_37(l1.s, ctx, Str(Units694))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units702 == <<4588, 55407, 24, 25>>
MemberValuejclcod4f_41(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units702) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units466), pos)
Units703 == <<4588, 55407, 24, 36>>
Memberjclcod4f_42(s, ctx) ==
  LET r == MemberValuejclcod4f_41(s, ctx, Units703) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_43(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_42(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units704 == <<4588, 55407, 24, 12>>
Calljclcod4f_44(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units691, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units704, Val(c), Undefined, Argumentsjclcod4f_43(c.s, ctx), Units691)
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units221, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_44(t.s, ctx)))
Units705 == <<4588, 55407, 25, 14>>
Calljclcod4f_46(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units691, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units705, Val(c), Undefined, Ok(c.s, <<Str(Units322)>>), Units691)
Assignjclcod4f_47(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units693, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_46(t.s, ctx)))
Statementsjclcod4f_48(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_45(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_47(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 294, 398>>, naming |-> [naming |-> "static", sfi |-> Units695, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_49(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units695, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_49(l1.s, ctx, Str(Units695))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units706 == <<4588, 55407, 30, 25>>
MemberValuejclcod4f_53(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units706) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units466), pos)
Units707 == <<4588, 55407, 30, 36>>
Memberjclcod4f_54(s, ctx) ==
  LET r == MemberValuejclcod4f_53(s, ctx, Units707) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_55(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_54(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units708 == <<4588, 55407, 30, 12>>
Calljclcod4f_56(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units691, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units708, Val(c), Undefined, Argumentsjclcod4f_55(c.s, ctx), Units691)
Assignjclcod4f_57(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units221, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_56(t.s, ctx)))
Units709 == <<4588, 55407, 31, 14>>
Calljclcod4f_58(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units691, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units709, Val(c), Undefined, Ok(c.s, <<Str(Units320)>>), Units691)
Assignjclcod4f_59(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units693, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_58(t.s, ctx)))
Statementsjclcod4f_60(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_27(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_57(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_59(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 399, 502>>, naming |-> [naming |-> "static", sfi |-> Units696, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_61(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_62(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units696, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_61(l1.s, ctx, Str(Units696))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_63(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units692, TRUE, <<>>))
Binaryjclcod4f_64(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units221, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units693, TRUE, <<>>))
Logicaljclcod4f_65(s, ctx) ==
  LET r == Unaryjclcod4f_63(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_64(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 503, 538>>, naming |-> [naming |-> "static", sfi |-> Units697, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_66(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_67(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units697, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_66(l1.s, ctx, Str(Units697))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_36(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_48(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_60(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_65(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_17(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_15(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_18(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 111, 118, 101, 109, 98, 101, 114>>, converted, {})
november == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 101, 99, 101, 109, 98, 101, 114>>, converted, {})
december == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 99, 116, 111, 98, 101, 114>>, converted, {})
october == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 111, 110, 116, 104, 76, 97, 98, 101, 108, 77, 97, 116, 99, 104, 101, 115, 78, 117, 109, 98, 101, 114>>, converted.args)
monthLabelMatchesNumber == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ november
        \/ december
        \/ october
Spec == /\ Init
        /\ [][Next]_vars
====
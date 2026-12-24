---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 5
LoopBasejclcod4f == 0
Units4 == StringUnits("monthTitle")
Units8 == StringUnits("rangePrompt")
Units25 == StringUnits("label")
Units82 == StringUnits("vanCalendar")
Units93 == StringUnits("codes")
Declarejclcod4f_1(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units93, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units94 == StringUnits("i")
Binaryjclcod4f_2(s, ctx) ==
  LET r == LocalValue(s, 3, Units94) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Assignjclcod4f_3(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units93, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(<<44>>)))
Ifjclcod4f_4(s, ctx) ==
  LET r == Binaryjclcod4f_2(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_3(r.s, ctx)) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units94) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units95 == StringUnits("charCodeAt")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units25) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units95), TRUE, Empty))
Units96 == <<4588, 55407, 7, 27>>
Units97 == StringUnits("label.charCodeAt")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units96, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx), Units97)
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units98 == StringUnits("String")
Units99 == <<4588, 55407, 7, 14>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units98, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units99, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units98)
Assignjclcod4f_15(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units93, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_9(old.s, ctx)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_15(q1.s, ctx), Val(q1))
Units100 == StringUnits("length")
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units25) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units100), pos)
Units101 == <<4588, 55407, 5, 29>>
Binaryjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 3, Units94) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_17(r.s, ctx, Units101))
Updatejclcod4f_19(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units94, TRUE)))
Declarejclcod4f_20(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units94, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_21(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_20([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_1(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_21(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units93)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
Units102 == StringUnits("labelCodes")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 190>>, naming |-> [naming |-> "static", sfi |-> Units102, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_23(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units102), <<>>), "FunctionDeclaration", f.v), f.v)
Units103 == StringUnits("tested")
Units104 == StringUnits("result")
Units105 == StringUnits("expected")
Units106 == StringUnits("fiveDayLimit")
Units107 == StringUnits("mayTitle")
Units108 == StringUnits("calendarLabelMatchesRequest")
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units103, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units104, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units105, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units103, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units109 == StringUnits("locale")
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units109, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units82), pos)
Units110 == <<4588, 55407, 18, 30>>
Memberjclcod4f_30(s, ctx) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units110) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units8), TRUE, Empty))
Units111 == <<4588, 55407, 18, 42>>
Units112 == StringUnits("locale.vanCalendar.rangePrompt")
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units111, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0])>>), Units112)
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units113 == <<4588, 55407, 18, 12>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units102, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units113, Val(c), Undefined, Argumentsjclcod4f_32(c.s, ctx), Units102)
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units104, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_33(t.s, ctx)))
Units114 == <<4588, 55407, 19, 14>>
Units115 == <<1059, 1082, 1072, 1078, 1080, 1090, 1077, 32, 1085, 1077, 32, 1073, 1086, 1083, 1077, 1077, 32, 53, 32, 1076, 1085, 1077, 1081>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units102, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units114, Val(c), Undefined, Ok(c.s, <<Str(Units115)>>), Units102)
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units105, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Statementsjclcod4f_37(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_34(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_36(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 191, 326>>, naming |-> [naming |-> "static", sfi |-> Units106, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units106, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units106))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units116 == <<4588, 55407, 24, 30>>
Memberjclcod4f_42(s, ctx) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units116) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units4), TRUE, Empty))
Units117 == <<4588, 55407, 24, 42>>
Units118 == StringUnits("locale.vanCalendar.monthTitle")
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_42(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units117, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2026, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0])>>), Units118)
Argumentsjclcod4f_44(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_43(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units119 == <<4588, 55407, 24, 12>>
Calljclcod4f_45(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units102, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units119, Val(c), Undefined, Argumentsjclcod4f_44(c.s, ctx), Units102)
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units104, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_45(t.s, ctx)))
Units120 == <<4588, 55407, 25, 14>>
Units121 == StringUnits("2026/5")
Calljclcod4f_47(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units102, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units120, Val(c), Undefined, Ok(c.s, <<Str(Units121)>>), Units102)
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units105, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_47(t.s, ctx)))
Statementsjclcod4f_49(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_46(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_48(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 327, 450>>, naming |-> [naming |-> "static", sfi |-> Units107, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units107, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units107))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_52(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units103, TRUE, <<>>))
Binaryjclcod4f_53(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units104, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units105, TRUE, <<>>))
Logicaljclcod4f_54(s, ctx) ==
  LET r == Unaryjclcod4f_52(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_53(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 451, 486>>, naming |-> [naming |-> "static", sfi |-> Units108, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_55(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_56(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units108, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_55(l1.s, ctx, Str(Units108))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_37(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_49(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_54(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_18(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_16(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_19(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 105, 118, 101, 68, 97, 121, 76, 105, 109, 105, 116>>, converted, {})
fiveDayLimit == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 97, 121, 84, 105, 116, 108, 101>>, converted, {})
mayTitle == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 97, 108, 101, 110, 100, 97, 114, 76, 97, 98, 101, 108, 77, 97, 116, 99, 104, 101, 115, 82, 101, 113, 117, 101, 115, 116>>, converted.args)
calendarLabelMatchesRequest == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ fiveDayLimit
        \/ mayTitle
Spec == /\ Init
        /\ [][Next]_vars
====
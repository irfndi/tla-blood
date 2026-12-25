---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 82
LoopBasejclcod4f == 23
Units45 == StringUnits("word")
Units128 == StringUnits("String")
Units142 == StringUnits("toCurrency")
Units241 == StringUnits("length")
Units534 == StringUnits("units")
Units1138 == StringUnits("-")
Units1738 == StringUnits("result")
Units2102 == StringUnits("encoded")
Declarejclcod4f_1(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units2102, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units2103 == StringUnits("i")
Binaryjclcod4f_2(s, ctx) ==
  LET r == LocalValue(s, 3, Units2103) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Assignjclcod4f_3(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units2102, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(Units1138)))
Ifjclcod4f_4(s, ctx) ==
  LET r == Binaryjclcod4f_2(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_3(r.s, ctx)) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units2103) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2104 == StringUnits("charCodeAt")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units45) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2104), TRUE, Empty))
Units2105 == <<4588, 55407, 7, 28>>
Units2106 == StringUnits("word.charCodeAt")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2105, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx), Units2106)
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2107 == <<4588, 55407, 7, 16>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units128, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2107, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units128)
Assignjclcod4f_15(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units2102, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_9(old.s, ctx)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_15(q1.s, ctx), Val(q1))
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units45) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units241), pos)
Units2108 == <<4588, 55407, 5, 28>>
Binaryjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 3, Units2103) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_17(r.s, ctx, Units2108))
Updatejclcod4f_19(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units2103, TRUE)))
Declarejclcod4f_20(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units2103, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_21(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_20([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_1(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_21(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units2102)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 198>>, naming |-> [naming |-> "static", sfi |-> Units534, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_23(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units534), <<>>), "FunctionDeclaration", f.v), f.v)
Units2109 == StringUnits("tested")
Units2110 == StringUnits("expected")
Units2111 == StringUnits("onePaisa")
Units2112 == StringUnits("twoPaise")
Units2113 == StringUnits("unitMatchesCount")
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2109, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1738, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2110, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2109, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units2114 == <<4588, 55407, 18, 18>>
Units2115 == StringUnits("1.01")
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units142, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2114, Val(c), Undefined, Ok(c.s, <<Str(Units2115)>>), Units142)
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_29(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2116 == <<4588, 55407, 18, 12>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units534, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2116, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units534)
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1738, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_31(t.s, ctx)))
Units2117 == <<4588, 55407, 19, 14>>
Units2118 == <<2703, 2709, 32, 2736, 2754, 2730, 2751, 2735, 2763, 32, 2693, 2728, 2759, 32, 2703, 2709, 32, 2730, 2760, 2744, 2763>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units534, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2117, Val(c), Undefined, Ok(c.s, <<Str(Units2118)>>), Units534)
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2110, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_33(t.s, ctx)))
Statementsjclcod4f_35(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_32(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_34(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 199, 307>>, naming |-> [naming |-> "static", sfi |-> Units2111, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2111, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units2111))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2119 == <<4588, 55407, 24, 18>>
Units2120 == StringUnits("1.02")
Calljclcod4f_39(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units142, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2119, Val(c), Undefined, Ok(c.s, <<Str(Units2120)>>), Units142)
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2121 == <<4588, 55407, 24, 12>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units534, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2121, Val(c), Undefined, Argumentsjclcod4f_40(c.s, ctx), Units534)
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1738, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_41(t.s, ctx)))
Units2122 == <<4588, 55407, 25, 14>>
Units2123 == <<2703, 2709, 32, 2736, 2754, 2730, 2751, 2735, 2763, 32, 2693, 2728, 2759, 32, 2732, 2759, 32, 2730, 2760, 2744, 2750>>
Calljclcod4f_43(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units534, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2122, Val(c), Undefined, Ok(c.s, <<Str(Units2123)>>), Units534)
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2110, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_43(t.s, ctx)))
Statementsjclcod4f_45(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_42(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_44(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 308, 416>>, naming |-> [naming |-> "static", sfi |-> Units2112, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_46(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_47(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2112, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_46(l1.s, ctx, Str(Units2112))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_48(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2109, TRUE, <<>>))
Binaryjclcod4f_49(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1738, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units2110, TRUE, <<>>))
Logicaljclcod4f_50(s, ctx) ==
  LET r == Unaryjclcod4f_48(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_49(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 417, 452>>, naming |-> [naming |-> "static", sfi |-> Units2113, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2113, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units2113))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_35(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_45(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_50(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_18(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_16(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_19(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 110, 101, 80, 97, 105, 115, 97>>, converted, {})
onePaisa == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 119, 111, 80, 97, 105, 115, 101>>, converted, {})
twoPaise == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<117, 110, 105, 116, 77, 97, 116, 99, 104, 101, 115, 67, 111, 117, 110, 116>>, converted.args)
unitMatchesCount == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ onePaisa
        \/ twoPaise
Spec == /\ Init
        /\ [][Next]_vars
====
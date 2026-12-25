---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
LoopBasejclcod4f == 0
Units13 == StringUnits("length")
Units3 == StringUnits("result")
Units8 == StringUnits("i")
Updatejclcod4f_15(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units8, TRUE)))
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units8) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Declarejclcod4f_2(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units3, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units8, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units15 == StringUnits("toCardinal")
Units23 == <<2604, 2617, 2673, 2596, 2608>>
Units1 == StringUnits("units")
Units2 == StringUnits("tested")
Units4 == StringUnits("expected")
Units5 == StringUnits("seventy")
Units6 == StringUnits("seventyTwo")
Units7 == StringUnits("spellingMatches")
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Assignjclcod4f_3(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units3, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Str(<<44>>)))
Ifjclcod4f_4(s, ctx) ==
  LET r == LocalValue(s, 3, Units8) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_3(r.s, ctx)) ELSE Ok(r.s, Undefined)
Units9 == StringUnits("text")
Units10 == StringUnits("charCodeAt")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units9) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units10), TRUE, Empty))
Units11 == <<4588, 55407, 7, 20>>
Units12 == StringUnits("text.charCodeAt")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units11, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx), Units12)
Assignjclcod4f_11(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units3, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", GetValueThen(Calljclcod4f_7(old.s, ctx)))
Statementsjclcod4f_12(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1))
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units9) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units13), pos)
Units14 == <<4588, 55407, 5, 28>>
Binaryjclcod4f_14(s, ctx) ==
  LET r == LocalValue(s, 3, Units8) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_13(r.s, ctx, Units14))
Forjclcod4f_17(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_16([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_18(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_2(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_17(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units3)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_18(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 163>>, naming |-> [naming |-> "static", sfi |-> Units1, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_19(l1.s, ctx, Str(Units1))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_23(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units16 == <<4588, 55407, 18, 18>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units15, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units16, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 70, m |-> <<>>, e |-> 0])>>), Units15)
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units17 == <<4588, 55407, 18, 12>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units17, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units1)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Units18 == <<4588, 55407, 19, 14>>
Units19 == <<2616, 2673, 2596, 2608>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units18, Val(c), Undefined, Ok(c.s, <<Str(Units19)>>), Units1)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Statementsjclcod4f_31(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_24(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_28(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_30(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 164, 251>>, naming |-> [naming |-> "static", sfi |-> Units5, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_32(l1.s, ctx, Str(Units5))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units20 == <<4588, 55407, 24, 18>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units15, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units20, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 72, m |-> <<>>, e |-> 0])>>), Units15)
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units21 == <<4588, 55407, 24, 12>>
Calljclcod4f_37(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units21, Val(c), Undefined, Argumentsjclcod4f_36(c.s, ctx), Units1)
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_37(t.s, ctx)))
Units22 == <<4588, 55407, 25, 14>>
Calljclcod4f_39(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units22, Val(c), Undefined, Ok(c.s, <<Str(Units23)>>), Units1)
Assignjclcod4f_40(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_39(t.s, ctx)))
Statementsjclcod4f_41(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_24(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_38(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_40(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 252, 340>>, naming |-> [naming |-> "static", sfi |-> Units6, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units6))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_44(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>))
Binaryjclcod4f_45(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4, TRUE, <<>>))
Logicaljclcod4f_46(s, ctx) ==
  LET r == Unaryjclcod4f_44(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_45(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 341, 376>>, naming |-> [naming |-> "static", sfi |-> Units7, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units7))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_31(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_41(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_46(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_14(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_12(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_15(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 101, 118, 101, 110, 116, 121>>, converted, {})
seventy == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 101, 118, 101, 110, 116, 121, 84, 119, 111>>, converted, {})
seventyTwo == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 112, 101, 108, 108, 105, 110, 103, 77, 97, 116, 99, 104, 101, 115>>, converted.args)
spellingMatches == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ seventy
        \/ seventyTwo
Spec == /\ Init
        /\ [][Next]_vars
====
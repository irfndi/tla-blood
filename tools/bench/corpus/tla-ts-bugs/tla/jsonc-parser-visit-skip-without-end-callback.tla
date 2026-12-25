---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units11 == StringUnits("value")
Units12 == StringUnits("String")
Units14 == StringUnits("push")
Arrayjclcod4f_4(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units10 == StringUnits("undefined")
Units8 == StringUnits("onObjectBegin")
Units18 == StringUnits("onObjectEnd")
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units11) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units17 == StringUnits("onLiteralValue")
Units24 == StringUnits(",")
Units20 == StringUnits("visit")
Units22 == StringUnits("join")
Units1 == StringUnits("tested")
Units2 == StringUnits("values")
Units3 == StringUnits("collectLiterals")
Units4 == StringUnits("checkSkipWithoutEndCallback")
Units5 == StringUnits("checkSkipWithEndCallback")
Units6 == StringUnits("skippedObjectKeepsSiblings")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units7 == StringUnits("seen")
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_4(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 111, 121>>, naming |-> [naming |-> "static", sfi |-> Units8, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_6(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 159, 166>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_7(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Units9 == StringUnits("withEndCallback")
Conditionaljclcod4f_8(s, ctx) ==
  LET r == LocalValue(s, 1, Units9) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Arrowjclcod4f_7(r.s, ctx, EmptyStr) ELSE IdentifierValue(r.s, ctx.lex, Units10, TRUE, <<>>)
Units13 == <<4588, 55407, 12, 17>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units12, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units13, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units12)
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_12(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units14), TRUE, Empty))
Units15 == <<4588, 55407, 12, 12>>
Units16 == StringUnits("seen.push")
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units15, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx), Units16)
Statementsjclcod4f_14(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_13(s, ctx)), Empty)
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_14(s, bodyCtx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 201, 250>>, naming |-> [naming |-> "static", sfi |-> Units17, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_15(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Objectjclcod4f_16(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units8), Arrowjclcod4f_6(o.s, ctx, Str(Units8))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units18), Conditionaljclcod4f_8(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units17), Arrowjclcod4f_15(p2.s, ctx, Str(Units17))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Units19 == StringUnits("[1,{\"skip\":2},3]")
Argumentsjclcod4f_17(s, ctx) ==
  LET a2 == Objectjclcod4f_16(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units19), Val(a2)>>)
Units21 == <<4588, 55407, 8, 3>>
Calljclcod4f_18(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units20, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units21, Val(c), Undefined, Argumentsjclcod4f_17(c.s, ctx), Units20)
Memberjclcod4f_19(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units22), TRUE, Empty))
Units23 == <<4588, 55407, 15, 15>>
Units25 == StringUnits("seen.join")
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units23, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units24)>>), Units25)
Statementsjclcod4f_21(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_18(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_20(q2.s, ctx))), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET b1 == LocalInitialize(s1, 1, Arg(args, 1)) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<Units7>>, isConst |-> TRUE]>>, 1) IN
  Statementsjclcod4f_21(s6, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 284>>, naming |-> [naming |-> "static", sfi |-> Units3, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_22(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_23(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_22(l1.s, ctx, Str(Units3))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units26 == <<4588, 55407, 20, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units26, Val(c), Undefined, Ok(c.s, <<False>>), Units3)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Statementsjclcod4f_27(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_24(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_26(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 285, 345>>, naming |-> [naming |-> "static", sfi |-> Units4, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_28(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_28(l1.s, ctx, Str(Units4))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units27 == <<4588, 55407, 25, 12>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27, Val(c), Undefined, Ok(c.s, <<True>>), Units3)
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_31(t.s, ctx)))
Statementsjclcod4f_33(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_24(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_32(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 346, 405>>, naming |-> [naming |-> "static", sfi |-> Units5, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units5))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_36(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>))
Binaryjclcod4f_37(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(<<49, 44, 51>>)))
Logicaljclcod4f_38(s, ctx) ==
  LET r == Unaryjclcod4f_36(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_37(r.s, ctx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 406, 438>>, naming |-> [naming |-> "static", sfi |-> Units6, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units6))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Ok(i.s, False) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Ok(i.s, Empty)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_27(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_33(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_38(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 107, 105, 112, 87, 105, 116, 104, 111, 117, 116, 69, 110, 100, 67, 97, 108, 108, 98, 97, 99, 107>>, converted, {})
checkSkipWithoutEndCallback == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 107, 105, 112, 87, 105, 116, 104, 69, 110, 100, 67, 97, 108, 108, 98, 97, 99, 107>>, converted, {})
checkSkipWithEndCallback == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 107, 105, 112, 112, 101, 100, 79, 98, 106, 101, 99, 116, 75, 101, 101, 112, 115, 83, 105, 98, 108, 105, 110, 103, 115>>, converted.args)
skippedObjectKeepsSiblings == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkSkipWithoutEndCallback
        \/ checkSkipWithEndCallback
Spec == /\ Init
        /\ [][Next]_vars
====
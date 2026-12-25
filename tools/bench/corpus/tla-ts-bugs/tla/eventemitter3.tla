---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units12 == StringUnits("once")
Units5 == StringUnits("EventEmitter")
Units3 == StringUnits("emit")
Units16 == StringUnits("on")
Units1 == StringUnits("calls")
Units2 == StringUnits("didEmit")
Units4 == StringUnits("runsOnce")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_4(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Units6 == <<4588, 55407, 8, 15>>
Newjclcod4f_5(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units6, Val(r), Ok(r.s, <<>>), Units5)
Units7 == StringUnits("bus")
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_5(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_7(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3), TRUE, Empty))
Units8 == <<4588, 55407, 10, 23>>
Units9 == StringUnits("ready")
Units10 == StringUnits("bus.emit")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units9)>>), Units10)
Units11 == StringUnits("isNested")
Ifjclcod4f_9(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units11, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, GetValueThen(Calljclcod4f_8(r.s, ctx))) ELSE Ok(r.s, Undefined)
Statementsjclcod4f_10(s, ctx) ==
  StatementResult(Ifjclcod4f_9(s, ctx), Empty)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 120, 167>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_11(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_12(s, ctx) ==
  LET a2 == Arrowjclcod4f_11(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units9), Val(a2)>>)
Memberjclcod4f_13(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units12), TRUE, Empty))
Units13 == <<4588, 55407, 9, 7>>
Units14 == StringUnits("bus.once")
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units13, Val(c).f, Val(c).this, Argumentsjclcod4f_12(c.s, ctx), Units14)
Updatejclcod4f_15(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, ResolveBinding(s, ctx, Units1, TRUE))
Statementsjclcod4f_16(s, ctx) ==
  StatementResult(Updatejclcod4f_15(s, ctx), Empty)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 191, 208>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_17(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_18(s, ctx) ==
  LET a2 == Arrowjclcod4f_17(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units9), Val(a2)>>)
Units15 == <<4588, 55407, 12, 7>>
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units15, Val(c).f, Val(c).this, Argumentsjclcod4f_18(c.s, ctx), Units14)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 252, 259>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_22(s, ctx) ==
  LET a2 == Arrowjclcod4f_21(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units9), Val(a2)>>)
Memberjclcod4f_23(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units16), TRUE, Empty))
Units17 == <<4588, 55407, 13, 29>>
Units18 == StringUnits("bus.on")
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units17, Val(c).f, Val(c).this, Argumentsjclcod4f_22(c.s, ctx), Units18)
Units19 == StringUnits("hasExtraListener")
Ifjclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 1, Units19) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, GetValueThen(Calljclcod4f_24(r.s, ctx))) ELSE Ok(r.s, Undefined)
Units20 == <<4588, 55407, 14, 7>>
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units20, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units9)>>), Units10)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Statementsjclcod4f_29(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_6(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_14(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_20(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Ifjclcod4f_25(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(GetValueThen(Calljclcod4f_27(q5.s, ctx)), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_28(q6.s, ctx), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<Units11>>, TRUE, FALSE) IN
  LET b1 == InitializeBoundName(s1, [ctx EXCEPT !.lex = env], Units11, Arg(args, 1), env, TRUE) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET b2 == LocalInitialize(b1.s, 1, Arg(args, 2)) IN IF IsAbrupt(b2) THEN b2 ELSE
  LET varEnv == env s4 == CreateVarBindings(b2.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<Units7>>, isConst |-> TRUE]>>, 1) IN
  Statementsjclcod4f_29(s6, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 302>>, naming |-> [naming |-> "static", sfi |-> Units3, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_30(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_30(l1.s, ctx, Str(Units3))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_32(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>))
Binaryjclcod4f_33(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_34(s, ctx) ==
  LET r == Unaryjclcod4f_32(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_33(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 303, 331>>, naming |-> [naming |-> "static", sfi |-> Units4, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_35(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_35(l1.s, ctx, Str(Units4))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_10(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_16(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Ok(i.s, Empty)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_34(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
            e2 == Convert1(e1.s, a[3])
        IN [s |-> e2.s, args |-> <<e1.v, e2.v>>]
  IN FaultActionOf(s, <<101, 109, 105, 116>>, converted, {})
emit(isNested, hasExtraListener) == heap' \in ApplyTo(Step2, <<heap, isNested, hasExtraListener>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 117, 110, 115, 79, 110, 99, 101>>, converted.args)
runsOnce == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \E isNested \in BOOLEAN, hasExtraListener \in BOOLEAN : emit(isNested, hasExtraListener)
Spec == /\ Init
        /\ [][Next]_vars
====
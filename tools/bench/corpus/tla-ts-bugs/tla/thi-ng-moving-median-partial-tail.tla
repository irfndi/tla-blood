---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 47
Units87 == StringUnits("x")
Units99 == StringUnits("complete")
Units100 == StringUnits("reduce")
Units118 == StringUnits("0")
Units120 == StringUnits("1")
Units121 == StringUnits("2")
Units148 == StringUnits("step")
Units150 == StringUnits("init")
Units163 == StringUnits("movingMedian")
Units229 == StringUnits("tested")
Units230 == StringUnits("result")
Units231 == StringUnits("expected")
Units232 == StringUnits("reducedWindow")
Units233 == StringUnits("directWindow")
Units234 == StringUnits("oneMedian")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units229, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units230, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units231, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units229, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Patternjclcod4f_6(s, ctx, value, env) ==
  LET it == GetIterator(s, value, "sync") IN IF IsAbrupt(it) THEN it ELSE
  LET e0 == [s |-> it.s, c |-> NormalCompletion(Empty), it |-> Val(it)] IN
  LET e1 == LET l1 == ResolveBindingIn(e0.s, ctx, Units150, env, TRUE) IN IF IsAbrupt(l1) THEN WithIt(l1, e0.it) ELSE LET n1 == IteratorNextForBinding(l1.s, e0.it) IN IF IsAbrupt(n1) THEN n1 ELSE IteratorBindThen(Val(l1), env, n1.it, n1) IN IF IsAbrupt(e1) THEN IteratorEndThen(e1) ELSE
  LET e2 == LET l2 == ResolveBindingIn(e1.s, ctx, Units99, env, TRUE) IN IF IsAbrupt(l2) THEN WithIt(l2, e1.it) ELSE LET n2 == IteratorNextForBinding(l2.s, e1.it) IN IF IsAbrupt(n2) THEN n2 ELSE IteratorBindThen(Val(l2), env, n2.it, n2) IN IF IsAbrupt(e2) THEN IteratorEndThen(e2) ELSE
  LET e3 == LET l3 == ResolveBindingIn(e2.s, ctx, Units148, env, TRUE) IN IF IsAbrupt(l3) THEN WithIt(l3, e2.it) ELSE LET n3 == IteratorNextForBinding(l3.s, e2.it) IN IF IsAbrupt(n3) THEN n3 ELSE IteratorBindThen(Val(l3), env, n3.it, n3) IN IF IsAbrupt(e3) THEN IteratorEndThen(e3) ELSE
  IteratorEndThen(e3)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 76, 83>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_8(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Units235 == StringUnits("xs")
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == LocalValue(s, 1, Units235) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 86, 93>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_9(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Arrayjclcod4f_10(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), LocalValue(a.s, 2, Units87)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Arrayjclcod4f_10(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units236 == StringUnits("concat")
Memberjclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 1, Units235) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units236), TRUE, Empty))
Units237 == <<4588, 55407, 9, 85>>
Units238 == StringUnits("xs.concat")
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units237, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx), Units238)
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_13(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 96, 120>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_14(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Arrayjclcod4f_15(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Arrowjclcod4f_8(a.s, ctx, EmptyStr)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Arrowjclcod4f_9(e1.s, ctx, EmptyStr)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units121), Arrowjclcod4f_14(e2.s, ctx, EmptyStr)) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == Arrayjclcod4f_15(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units239 == <<4588, 55407, 9, 34>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units163, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units239, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>), Units163)
Units240 == <<4588, 55407, 9, 49>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units240, Val(c).f, Val(c).this, Argumentsjclcod4f_16(c.s, ctx))
Declarejclcod4f_19(s, ctx) ==
  LET v1 == GetValueThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(v1) THEN v1 ELSE
  LET d1 == Patternjclcod4f_6(v1.s, ctx, Val(v1), ctx.lex) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units241 == <<4588, 55407, 10, 57>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units150, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units241, Val(c), Undefined, Ok(c.s, <<>>), Units150)
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units148, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_20(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Arrayjclcod4f_22(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units121), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Memberjclcod4f_23(s, ctx) ==
  LET r == Arrayjclcod4f_22(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units100), TRUE, Empty))
Units242 == <<4588, 55407, 10, 44>>
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units242, Val(c).f, Val(c).this, Argumentsjclcod4f_21(c.s, ctx))
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units243 == <<4588, 55407, 10, 27>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units99, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units243, Val(c), Undefined, Argumentsjclcod4f_25(c.s, ctx), Units99)
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units244 == StringUnits("JSON")
Units245 == StringUnits("stringify")
Memberjclcod4f_28(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units245), TRUE, Empty))
Units246 == <<4588, 55407, 10, 17>>
Units247 == StringUnits("JSON.stringify")
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units246, Val(c).f, Val(c).this, Argumentsjclcod4f_27(c.s, ctx), Units247)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units230, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units231, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<91, 50, 93>>)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_19(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_30(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_31(q3.s, ctx), Val(q3))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 212>>, naming |-> [naming |-> "static", sfi |-> Units232, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units232, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units232))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_37(s, ctx) ==
  LET a2 == Arrayjclcod4f_22(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Val(a2)>>)
Units248 == <<4588, 55407, 16, 31>>
Calljclcod4f_38(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units163, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units248, Val(c), Undefined, Argumentsjclcod4f_37(c.s, ctx), Units163)
Arrayjclcod4f_39(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == GetValueThen(Calljclcod4f_38(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIterator(e1.s, Val(e1), "sync") IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  Ok(e1p.s, Val(e1p)))
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == Arrayjclcod4f_39(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units249 == <<4588, 55407, 16, 17>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units249, Val(c).f, Val(c).this, Argumentsjclcod4f_40(c.s, ctx), Units247)
Assignjclcod4f_43(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units230, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_42(t.s, ctx)))
Statementsjclcod4f_45(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_43(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_31(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 213, 316>>, naming |-> [naming |-> "static", sfi |-> Units233, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_46(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_47(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units233, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_46(l1.s, ctx, Str(Units233))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_48(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units229, TRUE, <<>>))
Binaryjclcod4f_49(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units230, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units231, TRUE, <<>>))
Logicaljclcod4f_50(s, ctx) ==
  LET r == Unaryjclcod4f_48(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_49(r.s, ctx)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 317, 352>>, naming |-> [naming |-> "static", sfi |-> Units234, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units234, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units234))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET varEnv == env s4 == CreateVarBindings(s1, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<Units150, Units99, Units148>>, isConst |-> TRUE]>>, 1) IN
  Statementsjclcod4f_32(s6, bodyCtx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_45(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_50(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 100, 117, 99, 101, 100, 87, 105, 110, 100, 111, 119>>, converted, {})
reducedWindow == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 105, 114, 101, 99, 116, 87, 105, 110, 100, 111, 119>>, converted, {})
directWindow == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<111, 110, 101, 77, 101, 100, 105, 97, 110>>, converted.args)
oneMedian == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ reducedWindow
        \/ directWindow
Spec == /\ Init
        /\ [][Next]_vars
====
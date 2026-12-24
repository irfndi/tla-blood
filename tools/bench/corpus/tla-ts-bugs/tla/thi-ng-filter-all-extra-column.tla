---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 2
LoopBasejclcod4f == 2
Units1 == StringUnits("filterAll")
Units3 == StringUnits("length")
Units12 == StringUnits("i")
Updatenve86xys_33(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, ResolveBinding(s, ctx, Units12, TRUE))
Units22 == StringUnits("tested")
Units23 == StringUnits("result")
Units24 == StringUnits("expected")
Units25 == StringUnits("positiveQuantity")
Units26 == StringUnits("soldOut")
Units27 == StringUnits("orderTotal")
Units28 == StringUnits("columnsMatch")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units22, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units23, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units24, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units22, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Binaryjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, <<120>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_6(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 62, 81>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_7(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Units29 == StringUnits("0")
Units30 == StringUnits("1")
Units31 == StringUnits("2")
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units29), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units30), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units31), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units29), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units30), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units31), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 9, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == Arrowjclcod4f_7(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrayjclcod4f_8(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Arrayjclcod4f_9(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units32 == <<4588, 55407, 9, 27>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units32, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units1)
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units33 == StringUnits("JSON")
Units34 == StringUnits("stringify")
Memberjclcod4f_13(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units33, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units34), TRUE, Empty))
Units35 == <<4588, 55407, 9, 17>>
Units36 == StringUnits("JSON.stringify")
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units35, Val(c).f, Val(c).this, Argumentsjclcod4f_12(c.s, ctx), Units36)
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units23, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_14(t.s, ctx)))
Units37 == StringUnits("[[1,2],[5,9]]")
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units24, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units37)))
Statementsjclcod4f_17(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_15(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_16(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 138>>, naming |-> [naming |-> "static", sfi |-> Units25, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_18(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units25, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_18(l1.s, ctx, Str(Units25))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 200, 219>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_22(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Arrayjclcod4f_23(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units29), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units30), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_24(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units29), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units30), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == Arrowjclcod4f_22(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrayjclcod4f_23(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Arrayjclcod4f_24(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units38 == <<4588, 55407, 15, 27>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units38, Val(c), Undefined, Argumentsjclcod4f_25(c.s, ctx), Units1)
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units39 == <<4588, 55407, 15, 17>>
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units39, Val(c).f, Val(c).this, Argumentsjclcod4f_27(c.s, ctx), Units36)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units23, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Units40 == StringUnits("[[],[]]")
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units24, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units40)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_30(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_31(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 139, 264>>, naming |-> [naming |-> "static", sfi |-> Units26, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units26, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units26))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units41 == StringUnits("quantities")
Units42 == StringUnits("prices")
Units43 == StringUnits("items")
Patternjclcod4f_36(s, ctx, value, env) ==
  LET it == GetIterator(s, value, "sync") IN IF IsAbrupt(it) THEN it ELSE
  LET e0 == [s |-> it.s, c |-> NormalCompletion(Empty), it |-> Val(it)] IN
  LET e1 == LET l1 == ResolveBindingIn(e0.s, ctx, Units41, env, TRUE) IN IF IsAbrupt(l1) THEN WithIt(l1, e0.it) ELSE LET n1 == IteratorNextForBinding(l1.s, e0.it) IN IF IsAbrupt(n1) THEN n1 ELSE IteratorBindThen(Val(l1), env, n1.it, n1) IN IF IsAbrupt(e1) THEN IteratorEndThen(e1) ELSE
  LET e2 == LET l2 == ResolveBindingIn(e1.s, ctx, Units42, env, TRUE) IN IF IsAbrupt(l2) THEN WithIt(l2, e1.it) ELSE LET n2 == IteratorNextForBinding(l2.s, e1.it) IN IF IsAbrupt(n2) THEN n2 ELSE IteratorBindThen(Val(l2), env, n2.it, n2) IN IF IsAbrupt(e2) THEN IteratorEndThen(e2) ELSE
  LET e3 == LET l3 == ResolveBindingIn(e2.s, ctx, Units43, env, TRUE) IN IF IsAbrupt(l3) THEN WithIt(l3, e2.it) ELSE LET n3 == IteratorNextForBinding(l3.s, e2.it) IN IF IsAbrupt(n3) THEN n3 ELSE IteratorBindThen(Val(l3), env, n3.it, n3) IN IF IsAbrupt(e3) THEN IteratorEndThen(e3) ELSE
  IteratorEndThen(e3)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 343, 362>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Arrayjclcod4f_39(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units29), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units30), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units31), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Arrayjclcod4f_41(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units29), Ok(a.s, Str(<<65>>))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units30), Ok(e1.s, Str(<<66>>))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units31), Ok(e2.s, Str(<<67>>))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_42(s, ctx) ==
  LET a1 == Arrowjclcod4f_38(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrayjclcod4f_39(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Arrayjclcod4f_9(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Arrayjclcod4f_41(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Val(a1), Val(a2), Val(a3), Val(a4)>>)
Units44 == <<4588, 55407, 21, 39>>
Calljclcod4f_43(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units44, Val(c), Undefined, Argumentsjclcod4f_42(c.s, ctx), Units1)
Declarejclcod4f_44(s, ctx) ==
  LET v1 == GetValueThen(Calljclcod4f_43(s, ctx)) IN IF IsAbrupt(v1) THEN v1 ELSE
  LET d1 == Patternjclcod4f_36(v1.s, ctx, Val(v1), ctx.lex) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units45 == StringUnits("total")
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units45, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Memberjclcod4f_46(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units41, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, IdentifierValue(r.s, ctx.lex, Units12, TRUE, <<>>))
Memberjclcod4f_47(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units42, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, IdentifierValue(r.s, ctx.lex, Units12, TRUE, <<>>))
Binaryjclcod4f_48(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_46(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", GetValueThen(Memberjclcod4f_47(r.s, ctx)))
Assignjclcod4f_52(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units45, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Binaryjclcod4f_48(old.s, ctx))
Statementsjclcod4f_53(s, ctx) ==
  StatementResult(Assignjclcod4f_52(s, ctx), Empty)
MemberValuejclcod4f_54(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units41, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units3), pos)
Units46 == <<4588, 55407, 28, 34>>
Binaryjclcod4f_55(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units12, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_54(r.s, ctx, Units46))
Declarejclcod4f_57(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_58(s, ctx) ==
  LET env == NewDeclarativeEnvironment(s, ctx.lex) loopCtx == WithLex(ctx, env.e) IN BreakTargetThen((ForDeclarationThen(loopCtx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_57(BlockBindNames(env.s, env.e, <<Units12>>, FALSE), loopCtx))))
Arrayjclcod4f_59(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units29), IdentifierValue(a.s, ctx.lex, Units41, TRUE, <<>>)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units30), IdentifierValue(e1.s, ctx.lex, Units42, TRUE, <<>>)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units31), IdentifierValue(e2.s, ctx.lex, Units43, TRUE, <<>>)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(<<51>>), IdentifierValue(e3.s, ctx.lex, Units45, TRUE, <<>>)) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_60(s, ctx) ==
  LET a1 == Arrayjclcod4f_59(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units47 == <<4588, 55407, 31, 17>>
Calljclcod4f_62(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units47, Val(c).f, Val(c).this, Argumentsjclcod4f_60(c.s, ctx), Units36)
Assignjclcod4f_63(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units23, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_62(t.s, ctx)))
Units48 == StringUnits("[[2,3],[5,9],[\"A\",\"C\"],37]")
Assignjclcod4f_64(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units24, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units48)))
Statementsjclcod4f_65(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_44(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_45(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Forjclcod4f_58(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_63(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_64(q5.s, ctx), Val(q5))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 265, 635>>, naming |-> [naming |-> "static", sfi |-> Units27, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_66(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_67(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_66(l1.s, ctx, Str(Units27))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_68(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>))
Binaryjclcod4f_69(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units23, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units24, TRUE, <<>>))
Logicaljclcod4f_70(s, ctx) ==
  LET r == Unaryjclcod4f_68(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_69(r.s, ctx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 636, 671>>, naming |-> [naming |-> "static", sfi |-> Units28, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_71(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_72(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units28, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_71(l1.s, ctx, Str(Units28))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_17(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_32(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET varEnv == env s4 == CreateVarBindings(s1, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<Units41, Units42, Units43>>, isConst |-> TRUE], [names |-> <<Units45>>, isConst |-> FALSE]>>, 1) IN
  Statementsjclcod4f_65(s6, bodyCtx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_70(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_55(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_53(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatenve86xys_33(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 111, 115, 105, 116, 105, 118, 101, 81, 117, 97, 110, 116, 105, 116, 121>>, converted, {}, a, "positiveQuantity throws: ", ", at model.ts:7")
positiveQuantity == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 111, 108, 100, 79, 117, 116>>, converted, {}, a, "soldOut throws: ", ", at model.ts:13")
soldOut == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 114, 100, 101, 114, 84, 111, 116, 97, 108>>, converted, {}, a, "orderTotal throws: ", ", at model.ts:19")
orderTotal == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 111, 108, 117, 109, 110, 115, 77, 97, 116, 99, 104>>, converted.args)
columnsMatch == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ positiveQuantity
        \/ soldOut
        \/ orderTotal
Spec == /\ Init
        /\ [][Next]_vars
====
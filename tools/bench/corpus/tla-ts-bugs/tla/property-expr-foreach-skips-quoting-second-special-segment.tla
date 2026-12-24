---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 27
Units39 == StringUnits("isBracket")
Units49 == StringUnits("forEach")
Units89 == StringUnits("value")
Units120 == StringUnits("getter")
Units133 == StringUnits("join")
Units159 == StringUnits("expr")
Units182 == StringUnits("tested")
Units183 == StringUnits("quoted")
Units184 == StringUnits("expectedFlags")
Units185 == StringUnits("walkDashedPath")
Units186 == StringUnits("walkSingleDash")
Units187 == StringUnits("quotesEverySpecialSegment")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units182, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units183, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units89, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units184, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units188 == StringUnits("true,true")
Assignjclcod4f_6(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units184, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units188)))
Assignjclcod4f_7(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units182, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units189 == StringUnits("flags")
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units189, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_8(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units39) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units190 == StringUnits("push")
Memberjclcod4f_11(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units189, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units190), TRUE, Empty))
Units191 == <<4588, 55407, 13, 67>>
Units192 == StringUnits("flags.push")
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units191, Val(c).f, Val(c).this, Argumentsjclcod4f_10(c.s, ctx), Units192)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_12(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 116, 157>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_13(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Units193 == StringUnits("first-name.last-name")
Argumentsjclcod4f_14(s, ctx) ==
  LET a2 == Arrowjclcod4f_13(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units193), Val(a2)>>)
Memberjclcod4f_15(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units159, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units49), TRUE, Empty))
Units194 == <<4588, 55407, 13, 8>>
Units195 == StringUnits("expr.forEach")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units194, Val(c).f, Val(c).this, Argumentsjclcod4f_14(c.s, ctx), Units195)
Memberjclcod4f_17(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units189, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units133), TRUE, Empty))
Units196 == <<4588, 55407, 14, 18>>
Units197 == StringUnits(",")
Units198 == StringUnits("flags.join")
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units196, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units197)>>), Units198)
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units183, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_18(t.s, ctx)))
Units199 == StringUnits("last-name")
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units199), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Units200 == StringUnits("first-name")
Objectjclcod4f_21(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units200), Objectjclcod4f_20(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == Objectjclcod4f_21(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units201 == StringUnits("compiler")
Memberjclcod4f_23(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units201, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units120), TRUE, Empty))
Units202 == <<4588, 55407, 16, 29>>
Units203 == StringUnits("compiler.getter")
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units202, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units193), True>>), Units203)
Units204 == <<4588, 55407, 16, 65>>
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units204, Val(c).f, Val(c).this, Argumentsjclcod4f_22(c.s, ctx))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units205 == StringUnits("String")
Units206 == <<4588, 55407, 16, 13>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units205, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units206, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units205)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units89, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Statementsjclcod4f_29(s, ctx) ==
  StatementResult(Assignjclcod4f_28(s, ctx), Empty)
Units207 == StringUnits("error")
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units207) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units208 == <<4588, 55407, 18, 13>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units205, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units208, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units205)
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units89, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_31(t.s, ctx)))
Statementsjclcod4f_33(s, ctx) ==
  StatementResult(Assignjclcod4f_32(s, ctx), Empty)
Tryjclcod4f_34(s, ctx) ==
  LET r == Statementsjclcod4f_29(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_33(LocalInitialize(r.s, 1, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_35(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_9(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_16(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_19(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Tryjclcod4f_34(q5.s, ctx), Val(q5))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET varEnv == env s4 == CreateVarBindings(s1, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<Units189>>, isConst |-> TRUE]>>, 1) IN
  Statementsjclcod4f_35(s6, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 353>>, naming |-> [naming |-> "static", sfi |-> Units185, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units185, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units185))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units209 == StringUnits("true,false")
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units184, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units209)))
Units210 == <<4588, 55407, 26, 62>>
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units210, Val(c).f, Val(c).this, Argumentsjclcod4f_10(c.s, ctx), Units192)
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_44(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 465, 506>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Units211 == StringUnits("first-name.last")
Argumentsjclcod4f_46(s, ctx) ==
  LET a2 == Arrowjclcod4f_45(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units211), Val(a2)>>)
Units212 == <<4588, 55407, 26, 8>>
Calljclcod4f_48(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units212, Val(c).f, Val(c).this, Argumentsjclcod4f_46(c.s, ctx), Units195)
Units213 == <<4588, 55407, 27, 18>>
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units213, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units197)>>), Units198)
Assignjclcod4f_51(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units183, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_50(t.s, ctx)))
Units214 == StringUnits("last")
Objectjclcod4f_52(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units214), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_53(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units200), Objectjclcod4f_52(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_54(s, ctx) ==
  LET a1 == Objectjclcod4f_53(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units215 == <<4588, 55407, 28, 27>>
Calljclcod4f_56(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units215, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units211), True>>), Units203)
Units216 == <<4588, 55407, 28, 58>>
Calljclcod4f_57(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_56(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units216, Val(c).f, Val(c).this, Argumentsjclcod4f_54(c.s, ctx))
Argumentsjclcod4f_58(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_57(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units217 == <<4588, 55407, 28, 11>>
Calljclcod4f_59(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units205, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units217, Val(c), Undefined, Argumentsjclcod4f_58(c.s, ctx), Units205)
Assignjclcod4f_60(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units89, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_59(t.s, ctx)))
Statementsjclcod4f_61(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_38(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_9(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_48(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_51(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_60(q5.s, ctx), Val(q5))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 354, 629>>, naming |-> [naming |-> "static", sfi |-> Units186, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units186, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units186))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_64(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units182, TRUE, <<>>))
Binaryjclcod4f_65(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units183, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units184, TRUE, <<>>))
Binaryjclcod4f_66(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units89, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(<<51>>)))
Logicaljclcod4f_67(s, ctx) ==
  LET r == Binaryjclcod4f_65(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_66(r.s, ctx)
Logicaljclcod4f_68(s, ctx) ==
  LET r == Unaryjclcod4f_64(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_67(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 630, 689>>, naming |-> [naming |-> "static", sfi |-> Units187, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_69(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_70(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units187, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_69(l1.s, ctx, Str(Units187))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET varEnv == env s4 == CreateVarBindings(s1, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<Units189>>, isConst |-> TRUE]>>, 1) IN
  Statementsjclcod4f_61(s6, bodyCtx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_68(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<119, 97, 108, 107, 68, 97, 115, 104, 101, 100, 80, 97, 116, 104>>, converted, {}, a, "walkDashedPath throws: ", ", at model.ts:9")
walkDashedPath == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<119, 97, 108, 107, 83, 105, 110, 103, 108, 101, 68, 97, 115, 104>>, converted, {}, a, "walkSingleDash throws: ", ", at model.ts:22")
walkSingleDash == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<113, 117, 111, 116, 101, 115, 69, 118, 101, 114, 121, 83, 112, 101, 99, 105, 97, 108, 83, 101, 103, 109, 101, 110, 116>>, converted.args)
quotesEverySpecialSegment == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ walkDashedPath
        \/ walkSingleDash
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 460
LoopBasejclcod4f == 93
Units2 == StringUnits("length")
Units14 == StringUnits("0")
Units15 == StringUnits("1")
Units53 == StringUnits("join")
Units74 == StringUnits("Array")
Units108 == StringUnits("write")
Units112 == StringUnits("value")
Units167 == StringUnits("from")
Member74j0ustb_115(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units154, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units167), TRUE, Empty))
Units198 == StringUnits("Buffer.from")
Units298 == StringUnits("toString")
Units399 == StringUnits("String")
Units552 == StringUnits("message")
MemberValue74j0ustb_1375(s, ctx, pos) ==
  LET r == ResolveThisBinding(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units560), pos)
Units685 == StringUnits("error")
Units1229 == StringUnits("2")
Units1230 == StringUnits("3")
Units1231 == StringUnits("4")
Units1232 == StringUnits("Parser")
Units1299 == StringUnits("onError")
Units1432 == StringUnits("result")
Units1508 == StringUnits("onValue")
Units3333 == StringUnits("tested")
Units3334 == StringUnits("wholeValue")
Units3335 == StringUnits("didCheckWholeCharacter")
Units3336 == StringUnits("parseChunks")
Units3337 == StringUnits("checkSplitCharacter")
Units3338 == StringUnits("checkWholeCharacter")
Units3339 == StringUnits("keepsSplitCharacter")
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3333, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units112, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units685, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3334, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_11(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3335, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3344 == <<4588, 55407, 17, 18>>
Newjclcod4f_12(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1232, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units3344, Val(r), Ok(r.s, <<>>), Units1232)
Units3345 == StringUnits("parser")
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units3345, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_12(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3346 == StringUnits("emitted")
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3346, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3347 == StringUnits("failure")
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3347, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_16(s, ctx) ==
  LET r == LocalValue(s, 2, Units3345) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1508), TRUE, Empty))
Units3348 == <<4588, 55407, 21, 14>>
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == MemberValue74j0ustb_1375(s, ctx, Units3348) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units2), pos)
Units3349 == <<4588, 55407, 21, 20>>
Binaryjclcod4f_19(s, ctx) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units3349) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units3350 == StringUnits("item")
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3346, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units3350))
Ifjclcod4f_21(s, ctx) ==
  LET r == Binaryjclcod4f_19(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Assignjclcod4f_20(r.s, ctx)) ELSE Ok(r.s, Undefined)
Statementsjclcod4f_22(s, ctx) ==
  StatementResult(Ifjclcod4f_21(s, ctx), Empty)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
Units3351 == StringUnits("parser.onValue")
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 105, 174>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> Units3351], bare |-> FALSE]
Closurejclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, name, <<>>), "FunctionExpression", f.v), f.v)
Assignjclcod4f_24(s, ctx) ==
  LET t == Memberjclcod4f_16(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Closurejclcod4f_23(t.s, ctx, EmptyStr))
Memberjclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 2, Units3345) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1299), TRUE, Empty))
Units3352 == StringUnits("caught")
MemberValuejclcod4f_26(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units3352) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units552), pos)
Units3353 == <<4588, 55407, 24, 29>>
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == MemberValuejclcod4f_26(s, ctx, Units3353) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3354 == <<4588, 55407, 24, 15>>
Calljclcod4f_28(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units399, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3354, Val(c), Undefined, Argumentsjclcod4f_27(c.s, ctx), Units399)
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3347, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_28(t.s, ctx)))
Statementsjclcod4f_30(s, ctx) ==
  StatementResult(Assignjclcod4f_29(s, ctx), Empty)
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_30(s, bodyCtx)
Units3355 == StringUnits("parser.onError")
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 196, 250>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> Units3355], bare |-> TRUE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Assignjclcod4f_32(s, ctx) ==
  LET t == Memberjclcod4f_25(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Arrowjclcod4f_31(t.s, ctx, EmptyStr))
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Binaryjclcod4f_33(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3347, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(<<>>)))
Units3356 == StringUnits("chunk")
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units3356) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_35(s, ctx) ==
  LET r == LocalValue(s, 2, Units3345) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units108), TRUE, Empty))
Units3357 == <<4588, 55407, 27, 32>>
Units3358 == StringUnits("parser.write")
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3357, Val(c).f, Val(c).this, Argumentsjclcod4f_34(c.s, ctx), Units3358)
Ifjclcod4f_37(s, ctx) ==
  LET r == Binaryjclcod4f_33(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, GetValueThen(Calljclcod4f_36(r.s, ctx))) ELSE Ok(r.s, Undefined)
Statementsjclcod4f_38(s, ctx) ==
  StatementResult(Ifjclcod4f_37(s, ctx), Empty)
Units3359 == StringUnits("chunks")
ForInOfjclcod4f_39(s, ctx) ==
  BreakTargetThen(ForInOfHeadThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>, it |-> Empty, iterationKind |-> "iterate", iteratorKind |-> "sync", text |-> Units3359], LocalValue([s EXCEPT !.frame[3] = Empty], 1, Units3359)))
Units3360 == StringUnits("character")
Units3361 == StringUnits("codePointAt")
Memberjclcod4f_40(s, ctx) ==
  LET r == LocalValue(s, 1, Units3360) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3361), TRUE, Empty))
Units3362 == <<4588, 55407, 30, 57>>
Units3363 == StringUnits("character.codePointAt")
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_40(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3362, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units3363)
Memberjclcod4f_42(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_41(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units298), TRUE, Empty))
Units3364 == <<4588, 55407, 30, 72>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_42(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3364, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 16, m |-> <<>>, e |-> 0])>>))
Units3365 == StringUnits("toUpperCase")
Memberjclcod4f_44(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_43(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3365), TRUE, Empty))
Units3366 == <<4588, 55407, 30, 85>>
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3366, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Units3367 == StringUnits("U+")
Binaryjclcod4f_46(s, ctx) ==
  LET r == Ok(s, Str(Units3367)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_45(r.s, ctx)))
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_46(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 369, 441>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_48(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units3346, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrowjclcod4f_47(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_49(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units74, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units167), TRUE, Empty))
Units3368 == <<4588, 55407, 30, 11>>
Units3369 == StringUnits("Array.from")
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_49(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3368, Val(c).f, Val(c).this, Argumentsjclcod4f_48(c.s, ctx), Units3369)
Memberjclcod4f_51(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_50(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units53), TRUE, Empty))
Units3370 == <<4588, 55407, 30, 100>>
Units3227 == StringUnits(" ")
Calljclcod4f_52(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_51(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3370, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3227)>>))
Arrayjclcod4f_53(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), GetValueThen(Calljclcod4f_52(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), IdentifierValue(e1.s, ctx.lex, Units3347, TRUE, <<>>)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Statementsjclcod4f_54(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_13(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_14(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_15(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_24(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_32(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(ForInOfjclcod4f_39(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(ReturnValueThen(Arrayjclcod4f_53(q6.s, ctx)), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET b1 == LocalInitialize(s1, 1, Arg(args, 1)) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<>>, isConst |-> TRUE], [names |-> <<Units3346>>, isConst |-> FALSE], [names |-> <<Units3347>>, isConst |-> FALSE]>>, 1) IN
  Statementsjclcod4f_54(s6, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 473>>, naming |-> [naming |-> "static", sfi |-> Units3336, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_55(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_56(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3336, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_55(l1.s, ctx, Str(Units3336))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_57(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3333, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units3371 == <<4588, 55407, 38, 12>>
Units3372 == StringUnits("[\"")
Calljclcod4f_59(s, ctx) ==
  LET c == CalleeThen(Member74j0ustb_115(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3371, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3372)>>), Units198)
Arrayjclcod4f_60(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 226, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_61(s, ctx) ==
  LET a1 == Arrayjclcod4f_60(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3373 == <<4588, 55407, 39, 12>>
Calljclcod4f_63(s, ctx) ==
  LET c == CalleeThen(Member74j0ustb_115(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3373, Val(c).f, Val(c).this, Argumentsjclcod4f_61(c.s, ctx), Units198)
Arrayjclcod4f_64(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 130, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_65(s, ctx) ==
  LET a1 == Arrayjclcod4f_64(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3374 == <<4588, 55407, 40, 12>>
Calljclcod4f_67(s, ctx) ==
  LET c == CalleeThen(Member74j0ustb_115(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3374, Val(c).f, Val(c).this, Argumentsjclcod4f_65(c.s, ctx), Units198)
Arrayjclcod4f_68(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 172, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_69(s, ctx) ==
  LET a1 == Arrayjclcod4f_68(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3375 == <<4588, 55407, 41, 12>>
Calljclcod4f_71(s, ctx) ==
  LET c == CalleeThen(Member74j0ustb_115(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3375, Val(c).f, Val(c).this, Argumentsjclcod4f_69(c.s, ctx), Units198)
Units3376 == <<4588, 55407, 42, 12>>
Units3377 == StringUnits("\"]")
Calljclcod4f_73(s, ctx) ==
  LET c == CalleeThen(Member74j0ustb_115(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3376, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3377)>>), Units198)
Arrayjclcod4f_74(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), GetValueThen(Calljclcod4f_59(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), GetValueThen(Calljclcod4f_63(e1.s, ctx))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units1229), GetValueThen(Calljclcod4f_67(e2.s, ctx))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units1230), GetValueThen(Calljclcod4f_71(e3.s, ctx))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units1231), GetValueThen(Calljclcod4f_73(e4.s, ctx))) IN IF IsAbrupt(e5) THEN e5 ELSE
  Ok(e5.s, 5))
Argumentsjclcod4f_75(s, ctx) ==
  LET a1 == Arrayjclcod4f_74(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3378 == <<4588, 55407, 37, 18>>
Calljclcod4f_76(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3336, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3378, Val(c), Undefined, Argumentsjclcod4f_75(c.s, ctx), Units3336)
Declarejclcod4f_77(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1432, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_76(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_78(s, ctx) ==
  LET r == LocalValue(s, 1, Units1432) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Assignjclcod4f_79(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units112, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Memberjclcod4f_78(t.s, ctx)))
Memberjclcod4f_80(s, ctx) ==
  LET r == LocalValue(s, 1, Units1432) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Assignjclcod4f_81(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units685, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Memberjclcod4f_80(t.s, ctx)))
Statementsjclcod4f_82(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_57(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_77(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_79(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_81(q3.s, ctx), Val(q3))
Bodyjclcod4f_5(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_82(s, bodyCtx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 474, 699>>, naming |-> [naming |-> "static", sfi |-> Units3337, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_83(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_84(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3337, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_83(l1.s, ctx, Str(Units3337))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_85(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3335, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units3379 == <<4588, 55407, 50, 36>>
Calljclcod4f_87(s, ctx) ==
  LET c == CalleeThen(Member74j0ustb_115(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3379, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3372)>>), Units198)
Arrayjclcod4f_88(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 226, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 130, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units1229), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 172, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_89(s, ctx) ==
  LET a1 == Arrayjclcod4f_88(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3380 == <<4588, 55407, 50, 55>>
Calljclcod4f_91(s, ctx) ==
  LET c == CalleeThen(Member74j0ustb_115(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3380, Val(c).f, Val(c).this, Argumentsjclcod4f_89(c.s, ctx), Units198)
Units3381 == <<4588, 55407, 50, 88>>
Calljclcod4f_93(s, ctx) ==
  LET c == CalleeThen(Member74j0ustb_115(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3381, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3377)>>), Units198)
Arrayjclcod4f_94(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), GetValueThen(Calljclcod4f_87(a.s, ctx))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), GetValueThen(Calljclcod4f_91(e1.s, ctx))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units1229), GetValueThen(Calljclcod4f_93(e2.s, ctx))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_95(s, ctx) ==
  LET a1 == Arrayjclcod4f_94(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3382 == <<4588, 55407, 50, 16>>
Calljclcod4f_96(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3336, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3382, Val(c), Undefined, Argumentsjclcod4f_95(c.s, ctx), Units3336)
Memberjclcod4f_97(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_96(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Assignjclcod4f_98(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3334, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Memberjclcod4f_97(t.s, ctx)))
Statementsjclcod4f_99(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_85(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_98(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 700, 845>>, naming |-> [naming |-> "static", sfi |-> Units3338, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_100(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_101(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3338, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_100(l1.s, ctx, Str(Units3338))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_102(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3333, TRUE, <<>>))
Units3383 == StringUnits("U+20AC")
Binaryjclcod4f_103(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units112, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units3383)))
Logicaljclcod4f_104(s, ctx) ==
  LET r == Unaryjclcod4f_102(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_103(r.s, ctx)
Unaryjclcod4f_105(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3335, TRUE, <<>>))
Binaryjclcod4f_106(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3334, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units3383)))
Logicaljclcod4f_107(s, ctx) ==
  LET r == Unaryjclcod4f_105(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_106(r.s, ctx)
Logicaljclcod4f_108(s, ctx) ==
  LET r == Logicaljclcod4f_104(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_107(r.s, ctx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 846, 940>>, naming |-> [naming |-> "static", sfi |-> Units3339, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_109(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_110(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3339, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_109(l1.s, ctx, Str(Units3339))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_5([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_99(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_108(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET it == loop.it IN LET r == Call(s, it.next, it.iterator, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ~IsObject(Val(r)) THEN IteratorResultError(r.s, Val(r)) ELSE
    LET done == IteratorComplete(r.s, Val(r)) IN IF IsAbrupt(done) THEN done ELSE IF Val(done) THEN Ok(done.s, v) ELSE
    LET value == Get(done.s, Val(r), Str(Units112)) IN IF IsAbrupt(value) THEN value ELSE
    LET bound == ResultThen(ctx, LocalInitialize(value.s, 3, Val(value))) IN IF IsAbrupt(bound) THEN ForInOfClose(loop, it, bound) ELSE
    ForInOfStatementThen(ctx, loop, it, v, Statementsjclcod4f_38(bound.s, Val(bound)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 112, 108, 105, 116, 67, 104, 97, 114, 97, 99, 116, 101, 114>>, converted, {}, a, "checkSplitCharacter throws: ", ", at model.ts:35")
checkSplitCharacter == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 87, 104, 111, 108, 101, 67, 104, 97, 114, 97, 99, 116, 101, 114>>, converted, {}, a, "checkWholeCharacter throws: ", ", at model.ts:48")
checkWholeCharacter == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 83, 112, 108, 105, 116, 67, 104, 97, 114, 97, 99, 116, 101, 114>>, converted.args)
keepsSplitCharacter == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkSplitCharacter
        \/ checkWholeCharacter
Spec == /\ Init
        /\ [][Next]_vars
====
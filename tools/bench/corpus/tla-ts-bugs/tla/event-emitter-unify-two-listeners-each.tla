---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 60
Units138 == StringUnits("test")
Units63 == StringUnits("error")
Units199 == StringUnits("c")
Units211 == StringUnits("d")
Units310 == StringUnits("push")
Units314 == StringUnits("on")
Units360 == StringUnits("emit")
Units402 == StringUnits("name")
Units413 == StringUnits("expected")
Units414 == StringUnits("fromFirst")
Units415 == StringUnits("fromSecond")
Units416 == StringUnits("emitFromBoth")
Units417 == StringUnits("check")
Units418 == StringUnits("checkOneEach")
Units419 == StringUnits("holds")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units413, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units414, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units415, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units420 == StringUnits("ee")
Units421 == <<4588, 55407, 9, 17>>
Calljclcod4f_5(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units420, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units421, Val(c), Undefined, Ok(c.s, <<>>), Units420)
Units422 == StringUnits("first")
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units422, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_5(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units423 == <<4588, 55407, 10, 18>>
Calljclcod4f_7(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units420, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units423, Val(c), Undefined, Ok(c.s, <<>>), Units420)
Units424 == StringUnits("second")
Declarejclcod4f_8(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units424, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_7(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units425 == StringUnits("calls")
Declarejclcod4f_10(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units425, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_9(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_11(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units425, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units310), TRUE, Empty))
Units426 == <<4588, 55407, 12, 32>>
Units427 == StringUnits("calls.push")
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units426, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<97>>)>>), Units427)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 118, 138>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_13(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_14(s, ctx) ==
  LET a2 == Arrowjclcod4f_13(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units138), Val(a2)>>)
Memberjclcod4f_15(s, ctx) ==
  LET r == LocalValue(s, 2, Units422) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units314), TRUE, Empty))
Units428 == <<4588, 55407, 12, 9>>
Units429 == StringUnits("first.on")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units428, Val(c).f, Val(c).this, Argumentsjclcod4f_14(c.s, ctx), Units429)
Units430 == <<4588, 55407, 13, 46>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units430, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<98>>)>>), Units427)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 175, 195>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_20(s, ctx) ==
  LET a2 == Arrowjclcod4f_19(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units138), Val(a2)>>)
Units431 == <<4588, 55407, 13, 23>>
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units431, Val(c).f, Val(c).this, Argumentsjclcod4f_20(c.s, ctx), Units429)
Units432 == StringUnits("multiple")
Ifjclcod4f_23(s, ctx) ==
  LET r == LocalValue(s, 1, Units432) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, GetValueThen(Calljclcod4f_22(r.s, ctx))) ELSE Ok(r.s, Undefined)
Units433 == <<4588, 55407, 14, 33>>
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units433, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units199)>>), Units427)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 219, 239>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_26(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_27(s, ctx) ==
  LET a2 == Arrowjclcod4f_26(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units138), Val(a2)>>)
Memberjclcod4f_28(s, ctx) ==
  LET r == LocalValue(s, 3, Units424) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units314), TRUE, Empty))
Units434 == <<4588, 55407, 14, 10>>
Units435 == StringUnits("second.on")
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units434, Val(c).f, Val(c).this, Argumentsjclcod4f_27(c.s, ctx), Units435)
Units436 == <<4588, 55407, 15, 47>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units436, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units211)>>), Units427)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 277, 297>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_33(s, ctx) ==
  LET a2 == Arrowjclcod4f_32(s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units138), Val(a2)>>)
Units437 == <<4588, 55407, 15, 24>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units437, Val(c).f, Val(c).this, Argumentsjclcod4f_33(c.s, ctx), Units435)
Ifjclcod4f_36(s, ctx) ==
  LET r == LocalValue(s, 1, Units432) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, GetValueThen(Calljclcod4f_35(r.s, ctx))) ELSE Ok(r.s, Undefined)
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units415, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<>>)))
Argumentsjclcod4f_38(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units422) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 3, Units424) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units438 == StringUnits("unify")
Units439 == <<4588, 55407, 18, 5>>
Calljclcod4f_39(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units438, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units439, Val(c), Undefined, Argumentsjclcod4f_38(c.s, ctx), Units438)
Memberjclcod4f_40(s, ctx) ==
  LET r == LocalValue(s, 2, Units422) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units360), TRUE, Empty))
Units440 == <<4588, 55407, 19, 11>>
Units441 == StringUnits("first.emit")
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_40(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units440, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units138)>>), Units441)
Units442 == StringUnits("join")
Memberjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units425, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units442), TRUE, Empty))
Units443 == <<4588, 55407, 20, 23>>
Units444 == StringUnits(",")
Units445 == StringUnits("calls.join")
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_42(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units443, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units444)>>), Units445)
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units414, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_43(t.s, ctx)))
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units425, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Arrayjclcod4f_9(t.s, ctx))
Memberjclcod4f_47(s, ctx) ==
  LET r == LocalValue(s, 3, Units424) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units360), TRUE, Empty))
Units446 == <<4588, 55407, 22, 12>>
Units447 == StringUnits("second.emit")
Calljclcod4f_48(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_47(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units446, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units138)>>), Units447)
Units448 == <<4588, 55407, 23, 24>>
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_42(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units448, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units444)>>), Units445)
Assignjclcod4f_51(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units415, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_50(t.s, ctx)))
Statementsjclcod4f_52(s, ctx) ==
  LET q1 == StatementResult(GetValueThen(Calljclcod4f_39(s, ctx)), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_41(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_44(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_46(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_48(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_51(q5.s, ctx), Val(q5))
MemberValuejclcod4f_53(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units63) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units402), pos)
Units449 == StringUnits("threw ")
Units450 == <<4588, 55407, 25, 34>>
Binaryjclcod4f_54(s, ctx) ==
  LET r == Ok(s, Str(Units449)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_53(r.s, ctx, Units450))
Assignjclcod4f_55(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units414, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_54(t.s, ctx))
Statementsjclcod4f_56(s, ctx) ==
  StatementResult(Assignjclcod4f_55(s, ctx), Empty)
Tryjclcod4f_57(s, ctx) ==
  LET r == Statementsjclcod4f_52(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_56(LocalInitialize(r.s, 4, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_58(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_8(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_10(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_16(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Ifjclcod4f_23(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(GetValueThen(Calljclcod4f_29(q5.s, ctx)), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Ifjclcod4f_36(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Assignjclcod4f_37(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  StatementResult(Tryjclcod4f_57(q8.s, ctx), Val(q8))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET b1 == LocalInitialize(s1, 1, Arg(args, 1)) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<>>, isConst |-> TRUE], [names |-> <<>>, isConst |-> TRUE], [names |-> <<Units425>>, isConst |-> FALSE]>>, 1) IN
  Statementsjclcod4f_58(s6, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 549>>, naming |-> [naming |-> "static", sfi |-> Units416, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_59(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_60(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units416, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_59(l1.s, ctx, Str(Units416))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units451 == StringUnits("a,b,c,d")
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units413, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units451)))
Units452 == <<4588, 55407, 31, 3>>
Calljclcod4f_62(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units416, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units452, Val(c), Undefined, Ok(c.s, <<True>>), Units416)
Statementsjclcod4f_63(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_61(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_62(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 550, 604>>, naming |-> [naming |-> "static", sfi |-> Units417, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_64(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_65(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units417, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_64(l1.s, ctx, Str(Units417))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_66(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units413, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<97, 44, 99>>)))
Units453 == <<4588, 55407, 36, 3>>
Calljclcod4f_67(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units416, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units453, Val(c), Undefined, Ok(c.s, <<False>>), Units416)
Statementsjclcod4f_68(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_66(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_67(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 605, 656>>, naming |-> [naming |-> "static", sfi |-> Units418, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_69(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_70(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units418, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_69(l1.s, ctx, Str(Units418))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_71(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units414, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units413, TRUE, <<>>))
Binaryjclcod4f_72(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units415, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units413, TRUE, <<>>))
Logicaljclcod4f_73(s, ctx) ==
  LET r == Binaryjclcod4f_71(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_72(r.s, ctx)
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 657, 711>>, naming |-> [naming |-> "static", sfi |-> Units419, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_74(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_75(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units419, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_74(l1.s, ctx, Str(Units419))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_12(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_18(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_25(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_31(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_63(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_68(i.s, i.ctx)
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_73(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107>>, converted, {}, a, "check throws: ", ", at model.ts:29")
check == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 79, 110, 101, 69, 97, 99, 104>>, converted, {}, a, "checkOneEach throws: ", ", at model.ts:34")
checkOneEach == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<104, 111, 108, 100, 115>>, converted.args)
holds == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ check
        \/ checkOneEach
Spec == /\ Init
        /\ [][Next]_vars
====
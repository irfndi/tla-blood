---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 127
LoopBasejclcod4f == 10
InstantiateBasejclcod4f == 46
Units105 == StringUnits("value")
Units113 == StringUnits("0")
Units188 == StringUnits("String")
Units292 == StringUnits("isArray")
Units406 == StringUnits("Array")
Units413 == StringUnits("1")
Units818 == StringUnits("next")
Units855 == StringUnits("iterPipeline")
Units865 == StringUnits("amount")
Declarejclcod4f_1(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units865, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units866 == StringUnits("item")
Argumentsjclcod4f_2(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units866) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_3(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units406, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units292), TRUE, Empty))
Units867 == <<4588, 55407, 11, 23>>
Units868 == StringUnits("Array.isArray")
Calljclcod4f_4(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_3(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units867, Val(c).f, Val(c).this, Argumentsjclcod4f_2(c.s, ctx), Units868)
Units869 == StringUnits("values")
Memberjclcod4f_5(s, ctx) ==
  LET r == LocalValue(s, 3, Units866) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units869), TRUE, Empty))
Units870 == <<4588, 55407, 11, 50>>
Units871 == StringUnits("item.values")
Calljclcod4f_6(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_5(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units870, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units871)
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units872 == StringUnits("total")
Units873 == <<4588, 55407, 11, 39>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units872, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units873, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units872)
Conditionaljclcod4f_9(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_4(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_8(r.s, ctx)) ELSE LocalValue(r.s, 3, Units866)
Assignjclcod4f_18(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units865, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Conditionaljclcod4f_9(old.s, ctx))
Statementsjclcod4f_19(s, ctx) ==
  StatementResult(Assignjclcod4f_18(s, ctx), Empty)
Units874 == StringUnits("it")
ForInOfjclcod4f_20(s, ctx) ==
  BreakTargetThen(ForInOfHeadThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>, it |-> Empty, iterationKind |-> "iterate", iteratorKind |-> "sync", text |-> Units874], LocalValue([s EXCEPT !.frame[3] = Empty], 1, Units874)))
Arrayjclcod4f_21(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units113), LocalValue(a.s, 2, Units865)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Memberjclcod4f_22(s, ctx) ==
  LET r == Arrayjclcod4f_21(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units869), TRUE, Empty))
Units875 == <<4588, 55407, 13, 21>>
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units875, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_1(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(ForInOfjclcod4f_20(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_23(q2.s, ctx))), Val(q2))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_24(s, bodyCtx)
Units876 == StringUnits("subtotal")
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 26, 204>>, naming |-> [naming |-> "static", sfi |-> Units876, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_25(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units876), <<>>), "FunctionDeclaration", f.v), f.v)
Memberjclcod4f_26(s, ctx) ==
  LET r == LocalValue(s, 1, Units874) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units818), TRUE, Empty))
Units877 == <<4588, 55407, 15, 30>>
Units878 == StringUnits("it.next")
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_26(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units877, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units878)
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units105), pos)
Units879 == <<4588, 55407, 15, 37>>
Binaryjclcod4f_29(s, ctx) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units879) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_30(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units113), Binaryjclcod4f_29(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Memberjclcod4f_31(s, ctx) ==
  LET r == Arrayjclcod4f_30(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units869), TRUE, Empty))
Units880 == <<4588, 55407, 15, 48>>
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units880, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_32(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Units881 == StringUnits("handling")
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 225, 260>>, naming |-> [naming |-> "static", sfi |-> Units881, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units881, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units881))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units882 == <<4588, 55407, 16, 25>>
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_26(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units882, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units878)
MemberValuejclcod4f_37(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_36(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units105), pos)
Units883 == <<4588, 55407, 16, 32>>
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == MemberValuejclcod4f_37(s, bodyCtx, Units883) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Units884 == StringUnits("read")
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 278, 298>>, naming |-> [naming |-> "static", sfi |-> Units884, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units884, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units884))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units876) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 3, Units881) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == LocalValue(a2.s, 4, Units884) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units885 == <<4588, 55407, 17, 17>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units855, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units885, Val(c), Undefined, Argumentsjclcod4f_40(c.s, ctx), Units855)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units872, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_41(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units886 == StringUnits("items")
Memberjclcod4f_43(s, ctx) ==
  LET r == LocalValue(s, 1, Units886) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units869), TRUE, Empty))
Units887 == <<4588, 55407, 18, 22>>
Units888 == StringUnits("items.values")
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_43(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units887, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units888)
Argumentsjclcod4f_45(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_44(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units889 == <<4588, 55407, 18, 10>>
Calljclcod4f_46(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units872, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units889, Val(c), Undefined, Argumentsjclcod4f_45(c.s, ctx), Units872)
Statementsjclcod4f_47(s, ctx) ==
  LET q1 == StatementResult(Ok(s, Empty), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_34(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_39(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_42(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_46(q4.s, ctx))), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET b1 == LocalInitialize(s1, 1, Arg(args, 1)) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<>>, isConst |-> TRUE], [names |-> <<>>, isConst |-> TRUE], [names |-> <<Units872>>, isConst |-> TRUE]>>, 1) IN
  LET fs == InstantiateDeclarations(s6, bodyCtx, varEnv, <<[code |-> InstantiateBasejclcod4f + 1, mode |-> "local", name |-> Units876, slot |-> 2]>>, 1) IN
  Statementsjclcod4f_47(fs, bodyCtx)
Units890 == StringUnits("cost")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 389>>, naming |-> [naming |-> "static", sfi |-> Units890, inferred |-> Empty], bare |-> FALSE]
Instantiatejclcod4f_48(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units890), <<>>), "FunctionDeclaration", f.v), f.v)
Units891 == StringUnits("tested")
Units892 == StringUnits("result")
Units893 == StringUnits("expected")
Units894 == StringUnits("nestedBoxes")
Units895 == StringUnits("singleBox")
Units896 == StringUnits("chargesEveryBox")
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units891, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units892, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units893, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_53(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units891, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_54(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units113), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units413), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_55(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units113), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units413), Arrayjclcod4f_54(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_56(s, ctx) ==
  LET a1 == Arrayjclcod4f_55(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units897 == <<4588, 55407, 23, 19>>
Calljclcod4f_57(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units890, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units897, Val(c), Undefined, Argumentsjclcod4f_56(c.s, ctx), Units890)
Argumentsjclcod4f_58(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_57(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units898 == <<4588, 55407, 23, 12>>
Calljclcod4f_59(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units188, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units898, Val(c), Undefined, Argumentsjclcod4f_58(c.s, ctx), Units188)
Assignjclcod4f_60(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units892, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_59(t.s, ctx)))
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units893, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<56>>)))
Statementsjclcod4f_62(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_53(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_60(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_61(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 390, 471>>, naming |-> [naming |-> "static", sfi |-> Units894, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_63(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_64(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units894, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_63(l1.s, ctx, Str(Units894))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_66(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units113), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units413), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(<<50>>), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_67(s, ctx) ==
  LET a1 == Arrayjclcod4f_66(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units899 == <<4588, 55407, 29, 19>>
Calljclcod4f_68(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units890, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units899, Val(c), Undefined, Argumentsjclcod4f_67(c.s, ctx), Units890)
Argumentsjclcod4f_69(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_68(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units900 == <<4588, 55407, 29, 12>>
Calljclcod4f_70(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units188, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units900, Val(c), Undefined, Argumentsjclcod4f_69(c.s, ctx), Units188)
Assignjclcod4f_71(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units892, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_70(t.s, ctx)))
Assignjclcod4f_72(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units893, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<55>>)))
Statementsjclcod4f_73(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_53(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_71(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_72(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 472, 551>>, naming |-> [naming |-> "static", sfi |-> Units895, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_74(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_75(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units895, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_74(l1.s, ctx, Str(Units895))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_76(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units891, TRUE, <<>>))
Binaryjclcod4f_77(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units892, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units893, TRUE, <<>>))
Logicaljclcod4f_78(s, ctx) ==
  LET r == Unaryjclcod4f_76(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_77(r.s, ctx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 552, 587>>, naming |-> [naming |-> "static", sfi |-> Units896, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_79(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_80(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units896, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_79(l1.s, ctx, Str(Units896))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Undefined, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_62(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_73(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_78(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET it == loop.it IN LET r == Call(s, it.next, it.iterator, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ~IsObject(Val(r)) THEN IteratorResultError(r.s, Val(r)) ELSE
    LET done == IteratorComplete(r.s, Val(r)) IN IF IsAbrupt(done) THEN done ELSE IF Val(done) THEN Ok(done.s, v) ELSE
    LET value == Get(done.s, Val(r), Str(Units105)) IN IF IsAbrupt(value) THEN value ELSE
    LET bound == ResultThen(ctx, LocalInitialize(value.s, 3, Val(value))) IN IF IsAbrupt(bound) THEN ForInOfClose(loop, it, bound) ELSE
    ForInOfStatementThen(ctx, loop, it, v, Statementsjclcod4f_19(bound.s, Val(bound)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 101, 115, 116, 101, 100, 66, 111, 120, 101, 115>>, converted, {})
nestedBoxes == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 105, 110, 103, 108, 101, 66, 111, 120>>, converted, {})
singleBox == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 104, 97, 114, 103, 101, 115, 69, 118, 101, 114, 121, 66, 111, 120>>, converted.args)
chargesEveryBox == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ nestedBoxes
        \/ singleBox
Spec == /\ Init
        /\ [][Next]_vars
====
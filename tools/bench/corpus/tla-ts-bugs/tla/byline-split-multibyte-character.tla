---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1581
LoopBasejclcod4f == 228
Units14 == StringUnits("0")
Units15 == StringUnits("1")
Array4vvz4ohb_174(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units48 == StringUnits("push")
Units53 == StringUnits("join")
Units74 == StringUnits("Array")
Units97 == StringUnits("buffer")
Units113 == StringUnits("value")
Units170 == StringUnits("from")
Units301 == StringUnits("toString")
Units1516 == StringUnits(" ")
Units1548 == StringUnits("2")
Units1549 == StringUnits("3")
Units3295 == StringUnits("line")
Units4132 == StringUnits("toUpperCase")
Units5061 == StringUnits("stream")
Argumentsnve86xys_12629(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units5560) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units6996 == StringUnits("chunks")
Units7487 == StringUnits("_transform")
Units7490 == StringUnits("_flush")
Units8351 == StringUnits("LineStream")
Units8402 == StringUnits("lines")
Units10122 == StringUnits("tested")
Units10123 == StringUnits("wholeLine")
Units10124 == StringUnits("didCheckWholeCharacter")
Units10125 == StringUnits("readFirstLine")
Units10126 == StringUnits("checkSplitCharacter")
Units10127 == StringUnits("checkWholeCharacter")
Units10128 == StringUnits("decodesAcrossChunks")
MemberValuejclcod4f_2(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units4808, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units157), pos)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10122, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3295, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10123, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10124, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units10131 == StringUnits("byline")
MemberValuejclcod4f_11(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units10131, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units8351), pos)
Units10132 == <<4588, 55407, 16, 29>>
Units10133 == <<4588, 55407, 16, 18>>
Units10134 == StringUnits("byline.LineStream")
Newjclcod4f_12(s, ctx) ==
  LET r == MemberValuejclcod4f_11(s, ctx, Units10132) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units10133, Val(r), Ok(r.s, <<>>), Units10134)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units5061, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_12(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8402, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Array4vvz4ohb_174(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_16(s, ctx) ==
  LET r == LocalValue(s, 2, Units5061) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units48), TRUE, Empty))
Units10135 == StringUnits("emitted")
Memberjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 1, Units10135) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units301), TRUE, Empty))
Units10136 == <<4588, 55407, 19, 24>>
Units10137 == StringUnits("emitted.toString")
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10136, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units10137)
Argumentsjclcod4f_19(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_20(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units8402, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units48), TRUE, Empty))
Units10138 == <<4588, 55407, 19, 11>>
Units10139 == StringUnits("lines.push")
Calljclcod4f_21(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_20(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10138, Val(c).f, Val(c).this, Argumentsjclcod4f_19(c.s, ctx), Units10139)
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(GetValueThen(Calljclcod4f_21(s, ctx)), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(ReturnValueThen(Ok(q1.s, True)), Val(q1))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
Units10140 == StringUnits("stream.push")
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 93, 163>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> Units10140], bare |-> TRUE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Assignjclcod4f_24(s, ctx) ==
  LET t == Memberjclcod4f_16(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Arrowjclcod4f_23(t.s, ctx, EmptyStr))
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units10141 == <<4588, 55407, 22, 62>>
Memberjclcod4f_27(s, ctx) ==
  LET r == MemberValuejclcod4f_2(s, ctx, Units10141) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units170), TRUE, Empty))
Units10142 == <<4588, 55407, 22, 69>>
Units10143 == StringUnits("bufferModule.Buffer.from")
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10142, Val(c).f, Val(c).this, Argumentsnve86xys_12629(c.s, ctx), Units10143)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 257, 264>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a3 == Arrowjclcod4f_29(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Str(Units97), Val(a3)>>)
Memberjclcod4f_31(s, ctx) ==
  LET r == LocalValue(s, 2, Units5061) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units7487), TRUE, Empty))
Units10144 == <<4588, 55407, 22, 38>>
Units10145 == StringUnits("stream._transform")
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10144, Val(c).f, Val(c).this, Argumentsjclcod4f_30(c.s, ctx), Units10145)
ForInOfjclcod4f_33(s, ctx) ==
  BreakTargetThen(ForInOfHeadThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>, it |-> Empty, iterationKind |-> "iterate", iteratorKind |-> "sync", text |-> Units6996], LocalValue([s EXCEPT !.frame[3] = Empty], 1, Units6996)))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 284, 291>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_35(s, ctx) ==
  LET a1 == Arrowjclcod4f_34(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_36(s, ctx) ==
  LET r == LocalValue(s, 2, Units5061) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units7490), TRUE, Empty))
Units10146 == <<4588, 55407, 23, 10>>
Units10147 == StringUnits("stream._flush")
Calljclcod4f_37(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_36(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10146, Val(c).f, Val(c).this, Argumentsjclcod4f_35(c.s, ctx), Units10147)
Memberjclcod4f_38(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units8402, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Units10148 == StringUnits("character")
Units10149 == StringUnits("codePointAt")
Memberjclcod4f_39(s, ctx) ==
  LET r == LocalValue(s, 1, Units10148) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units10149), TRUE, Empty))
Units10150 == <<4588, 55407, 24, 63>>
Units10151 == StringUnits("character.codePointAt")
Calljclcod4f_40(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_39(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10150, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units10151)
Memberjclcod4f_41(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_40(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units301), TRUE, Empty))
Units10152 == <<4588, 55407, 24, 78>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_41(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units10152, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 16, m |-> <<>>, e |-> 0])>>))
Memberjclcod4f_43(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_42(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units4132), TRUE, Empty))
Units10153 == <<4588, 55407, 24, 91>>
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_43(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units10153, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Units10154 == StringUnits("U+")
Binaryjclcod4f_45(s, ctx) ==
  LET r == Ok(s, Str(Units10154)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_44(r.s, ctx)))
Bodyjclcod4f_5(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_45(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 325, 397>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_46(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_47(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrowjclcod4f_46(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_48(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units74, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units170), TRUE, Empty))
Units10155 == <<4588, 55407, 24, 16>>
Units10156 == StringUnits("Array.from")
Calljclcod4f_49(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_48(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10155, Val(c).f, Val(c).this, Argumentsjclcod4f_47(c.s, ctx), Units10156)
Memberjclcod4f_50(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_49(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units53), TRUE, Empty))
Units10157 == <<4588, 55407, 24, 106>>
Calljclcod4f_51(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_50(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units10157, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1516)>>))
Statementsjclcod4f_52(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_13(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_15(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_24(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(ForInOfjclcod4f_33(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_37(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_51(q5.s, ctx))), Val(q5))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET env == ctx.lex s1 == CreateBindings(s, env, <<>>, TRUE, FALSE) IN
  LET b1 == LocalInitialize(s1, 1, Arg(args, 1)) IN IF IsAbrupt(b1) THEN b1 ELSE
  LET varEnv == env s4 == CreateVarBindings(b1.s, env, <<>>, env, FALSE, {}) IN
  LET bodyCtx == [ctx EXCEPT !.lex = varEnv, !.var = varEnv] IN
  LET s6 == CreateLexicalDeclarations(s4, varEnv, <<[names |-> <<>>, isConst |-> TRUE], [names |-> <<Units8402>>, isConst |-> TRUE]>>, 1) IN
  Statementsjclcod4f_52(s6, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 411>>, naming |-> [naming |-> "static", sfi |-> Units10125, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_53(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_54(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10125, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_53(l1.s, ctx, Str(Units10125))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_55(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units10122, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_56(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 104, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 195, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_57(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 169, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_58(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Arrayjclcod4f_56(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), Arrayjclcod4f_57(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_59(s, ctx) ==
  LET a1 == Arrayjclcod4f_58(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units10158 == <<4588, 55407, 29, 10>>
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units10125, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10158, Val(c), Undefined, Argumentsjclcod4f_59(c.s, ctx), Units10125)
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3295, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_60(t.s, ctx)))
Statementsjclcod4f_62(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_55(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_61(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 412, 491>>, naming |-> [naming |-> "static", sfi |-> Units10126, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_63(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_64(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10126, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_63(l1.s, ctx, Str(Units10126))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_65(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units10124, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_66(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 104, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units15), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 195, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units1548), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 169, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units1549), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Arrayjclcod4f_67(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units14), Arrayjclcod4f_66(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_68(s, ctx) ==
  LET a1 == Arrayjclcod4f_67(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units10159 == <<4588, 55407, 34, 15>>
Calljclcod4f_69(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units10125, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10159, Val(c), Undefined, Argumentsjclcod4f_68(c.s, ctx), Units10125)
Assignjclcod4f_70(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units10123, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_69(t.s, ctx)))
Statementsjclcod4f_71(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_65(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_70(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 492, 590>>, naming |-> [naming |-> "static", sfi |-> Units10127, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_72(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_73(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10127, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_72(l1.s, ctx, Str(Units10127))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_74(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units10122, TRUE, <<>>))
Units10160 == StringUnits("U+68 U+E9")
Binaryjclcod4f_75(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3295, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units10160)))
Logicaljclcod4f_76(s, ctx) ==
  LET r == Unaryjclcod4f_74(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_75(r.s, ctx)
Unaryjclcod4f_77(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units10124, TRUE, <<>>))
Binaryjclcod4f_78(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units10123, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units10160)))
Logicaljclcod4f_79(s, ctx) ==
  LET r == Unaryjclcod4f_77(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_78(r.s, ctx)
Logicaljclcod4f_80(s, ctx) ==
  LET r == Logicaljclcod4f_76(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_79(r.s, ctx)
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 591, 689>>, naming |-> [naming |-> "static", sfi |-> Units10128, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_81(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_82(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10128, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_81(l1.s, ctx, Str(Units10128))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_5([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_62(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_71(i.s, i.ctx)
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_80(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET it == loop.it IN LET r == Call(s, it.next, it.iterator, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ~IsObject(Val(r)) THEN IteratorResultError(r.s, Val(r)) ELSE
    LET done == IteratorComplete(r.s, Val(r)) IN IF IsAbrupt(done) THEN done ELSE IF Val(done) THEN Ok(done.s, v) ELSE
    LET value == Get(done.s, Val(r), Str(Units113)) IN IF IsAbrupt(value) THEN value ELSE
    LET bound == ResultThen(ctx, LocalInitialize(value.s, 3, Val(value))) IN IF IsAbrupt(bound) THEN ForInOfClose(loop, it, bound) ELSE
    ForInOfStatementThen(ctx, loop, it, v, GetValueThen(Calljclcod4f_32(bound.s, Val(bound))))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 112, 108, 105, 116, 67, 104, 97, 114, 97, 99, 116, 101, 114>>, converted, {}, a, "checkSplitCharacter throws: ", ", at model.ts:27")
checkSplitCharacter == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 87, 104, 111, 108, 101, 67, 104, 97, 114, 97, 99, 116, 101, 114>>, converted, {}, a, "checkWholeCharacter throws: ", ", at model.ts:32")
checkWholeCharacter == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<100, 101, 99, 111, 100, 101, 115, 65, 99, 114, 111, 115, 115, 67, 104, 117, 110, 107, 115>>, converted.args)
decodesAcrossChunks == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkSplitCharacter
        \/ checkWholeCharacter
Spec == /\ Init
        /\ [][Next]_vars
====
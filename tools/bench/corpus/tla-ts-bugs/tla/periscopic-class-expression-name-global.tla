---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 20
Units2 == StringUnits("type")
Units12 == StringUnits("Identifier")
Units57 == StringUnits("result")
Arrayydwz1xm5_161(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units115 == StringUnits("globals")
Units117 == StringUnits("scope")
Units121 == StringUnits("name")
Units123 == StringUnits("declarations")
Units138 == StringUnits("id")
Units147 == StringUnits("FunctionExpression")
Units156 == StringUnits("params")
Units180 == StringUnits("0")
Units187 == StringUnits("BlockStatement")
Units202 == StringUnits("expression")
Units220 == StringUnits("analyze")
Units236 == StringUnits("argument")
Units310 == StringUnits("identifier")
Units311 == StringUnits("literal")
Units312 == StringUnits("program")
Units313 == StringUnits("describe")
Units314 == StringUnits("makeCall")
Units315 == StringUnits("tested")
Units316 == StringUnits("classExpression")
Units317 == StringUnits("functionExpression")
Units318 == StringUnits("didCheckFunctionExpression")
Units319 == StringUnits("checkClassExpression")
Units320 == StringUnits("checkFunctionExpression")
Units321 == StringUnits("expressionNamesAreLocal")
Objectjclcod4f_2(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), Ok(o.s, Str(Units12))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units121), LocalValue(p1.s, 1, Units121)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Objectjclcod4f_2(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 48>>, naming |-> [naming |-> "static", sfi |-> Units310, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_3(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units310, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_3(l1.s, ctx, Str(Units310))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 49, 132>>, naming |-> [naming |-> "static", sfi |-> Units311, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_5(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units311, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_5(l1.s, ctx, Str(Units311))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units322 == StringUnits("Program")
Units323 == StringUnits("sourceType")
Units324 == StringUnits("module")
Units325 == StringUnits("body")
Objectjclcod4f_7(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), Ok(o.s, Str(Units322))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units323), Ok(p1.s, Str(Units324))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units325), LocalValue(p2.s, 1, Units325)) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Objectjclcod4f_7(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 133, 201>>, naming |-> [naming |-> "static", sfi |-> Units312, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_8(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units312, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_8(l1.s, ctx, Str(Units312))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == LocalValue(s, 1, <<97, 115, 116>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units326 == <<4588, 55407, 10, 18>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units220, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units326, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units220)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units57, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_11(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units57) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units115), pos)
Units327 == <<4588, 55407, 11, 30>>
Units328 == StringUnits("keys")
Memberjclcod4f_14(s, ctx) ==
  LET r == MemberValuejclcod4f_13(s, ctx, Units327) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units328), TRUE, Empty))
Units329 == <<4588, 55407, 11, 38>>
Units330 == StringUnits("result.globals.keys")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units329, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units330)
Arrayjclcod4f_16(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == GetValueThen(Calljclcod4f_15(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIterator(e1.s, Val(e1), "sync") IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  Ok(e1p.s, Val(e1p)))
Units331 == StringUnits("sort")
Memberjclcod4f_17(s, ctx) ==
  LET r == Arrayjclcod4f_16(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units331), TRUE, Empty))
Units332 == <<4588, 55407, 11, 46>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units332, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Units333 == StringUnits("join")
Memberjclcod4f_19(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units333), TRUE, Empty))
Units334 == <<4588, 55407, 11, 53>>
Units335 == StringUnits(",")
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units334, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units335)>>))
Declarejclcod4f_21(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units115, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_20(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_22(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units57) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units117), pos)
Units336 == <<4588, 55407, 12, 31>>
MemberValuejclcod4f_23(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_22(s, ctx, Units336) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units123), pos)
Units337 == <<4588, 55407, 12, 37>>
Memberjclcod4f_24(s, ctx) ==
  LET r == MemberValuejclcod4f_23(s, ctx, Units337) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units328), TRUE, Empty))
Units338 == <<4588, 55407, 12, 50>>
Units339 == StringUnits("result.scope.declarations.keys")
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_24(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units338, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units339)
Arrayjclcod4f_26(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == GetValueThen(Calljclcod4f_25(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIterator(e1.s, Val(e1), "sync") IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  Ok(e1p.s, Val(e1p)))
Memberjclcod4f_27(s, ctx) ==
  LET r == Arrayjclcod4f_26(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units331), TRUE, Empty))
Units340 == <<4588, 55407, 12, 58>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units340, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Memberjclcod4f_29(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units333), TRUE, Empty))
Units341 == <<4588, 55407, 12, 65>>
Calljclcod4f_30(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units341, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units335)>>))
Units342 == StringUnits("declared")
Declarejclcod4f_31(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units342, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_30(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units343 == StringUnits("globals: ")
Binaryjclcod4f_32(s, ctx) ==
  LET r == Ok(s, Str(Units343)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 3, Units115))
Units344 == StringUnits("; declared: ")
Binaryjclcod4f_33(s, ctx) ==
  LET r == Binaryjclcod4f_32(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units344)))
Binaryjclcod4f_34(s, ctx) ==
  LET r == Binaryjclcod4f_33(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 4, Units342))
Statementsjclcod4f_35(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_12(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_21(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_31(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(ReturnValueThen(Binaryjclcod4f_34(q3.s, ctx)), Val(q3))
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_35(s, bodyCtx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 202, 450>>, naming |-> [naming |-> "static", sfi |-> Units313, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units313, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units313))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units345 == <<4588, 55407, 22, 17>>
Calljclcod4f_38(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units310, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units345, Val(c), Undefined, Ok(c.s, <<Str(<<117, 115, 101>>)>>), Units310)
Arrayjclcod4f_39(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units180), LocalValue(a.s, 1, Units236)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Units346 == StringUnits("CallExpression")
Units347 == StringUnits("callee")
Units348 == StringUnits("arguments")
Units349 == StringUnits("optional")
Objectjclcod4f_40(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), Ok(o.s, Str(Units346))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units347), GetValueThen(Calljclcod4f_38(p1.s, ctx))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units348), Arrayjclcod4f_39(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units349), Ok(p3.s, False)) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Units350 == StringUnits("ExpressionStatement")
Objectjclcod4f_41(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), Ok(o.s, Str(Units350))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units202), Objectjclcod4f_40(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Arrayjclcod4f_42(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units180), Objectjclcod4f_41(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_43(s, ctx) ==
  LET a1 == Arrayjclcod4f_42(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units351 == <<4588, 55407, 17, 3>>
Calljclcod4f_44(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units312, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units351, Val(c), Undefined, Argumentsjclcod4f_43(c.s, ctx), Units312)
Bodyjclcod4f_5(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_44(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 451, 688>>, naming |-> [naming |-> "static", sfi |-> Units314, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units314, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units314))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_47(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units315, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units316, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units317, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units318, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_51(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units315, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units352 == <<4588, 55407, 39, 11>>
Units353 == StringUnits("Widget")
Calljclcod4f_52(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units310, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units352, Val(c), Undefined, Ok(c.s, <<Str(Units353)>>), Units310)
Units354 == StringUnits("ClassBody")
Objectjclcod4f_54(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), Ok(o.s, Str(Units354))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units325), Arrayydwz1xm5_161(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Units355 == StringUnits("ClassExpression")
Units356 == StringUnits("superClass")
Objectjclcod4f_55(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), Ok(o.s, Str(Units355))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units138), GetValueThen(Calljclcod4f_52(p1.s, ctx))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units356), Ok(p2.s, Null)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units325), Objectjclcod4f_54(p3.s, ctx)) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Argumentsjclcod4f_56(s, ctx) ==
  LET a1 == Objectjclcod4f_55(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units357 == <<4588, 55407, 37, 5>>
Calljclcod4f_57(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units314, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units357, Val(c), Undefined, Argumentsjclcod4f_56(c.s, ctx), Units314)
Argumentsjclcod4f_58(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_57(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units358 == <<4588, 55407, 36, 21>>
Calljclcod4f_59(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units313, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units358, Val(c), Undefined, Argumentsjclcod4f_58(c.s, ctx), Units313)
Assignjclcod4f_60(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units316, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_59(t.s, ctx)))
Statementsjclcod4f_61(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_51(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_60(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 689, 904>>, naming |-> [naming |-> "static", sfi |-> Units319, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units319, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units319))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_64(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units318, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units359 == <<4588, 55407, 51, 11>>
Calljclcod4f_65(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units310, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units359, Val(c), Undefined, Ok(c.s, <<Str(Units353)>>), Units310)
Objectjclcod4f_68(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), Ok(o.s, Str(Units187))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units325), Arrayydwz1xm5_161(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Units360 == StringUnits("generator")
Units361 == StringUnits("async")
Objectjclcod4f_69(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), Ok(o.s, Str(Units147))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units138), GetValueThen(Calljclcod4f_65(p1.s, ctx))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units202), Ok(p2.s, False)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units360), Ok(p3.s, False)) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units361), Ok(p4.s, False)) IN IF IsAbrupt(p5) THEN p5 ELSE
  LET p6 == CreateDataThen(Val(o), Str(Units156), Arrayydwz1xm5_161(p5.s, ctx)) IN IF IsAbrupt(p6) THEN p6 ELSE
  LET p7 == CreateDataThen(Val(o), Str(Units325), Objectjclcod4f_68(p6.s, ctx)) IN IF IsAbrupt(p7) THEN p7 ELSE
  Ok(p7.s, Val(o))
Argumentsjclcod4f_70(s, ctx) ==
  LET a1 == Objectjclcod4f_69(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units362 == <<4588, 55407, 49, 5>>
Calljclcod4f_71(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units314, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units362, Val(c), Undefined, Argumentsjclcod4f_70(c.s, ctx), Units314)
Argumentsjclcod4f_72(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_71(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units363 == <<4588, 55407, 48, 24>>
Calljclcod4f_73(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units313, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units363, Val(c), Undefined, Argumentsjclcod4f_72(c.s, ctx), Units313)
Assignjclcod4f_74(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units317, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_73(t.s, ctx)))
Statementsjclcod4f_75(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_64(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_74(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 905, 1214>>, naming |-> [naming |-> "static", sfi |-> Units320, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_76(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_77(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units320, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_76(l1.s, ctx, Str(Units320))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_78(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units315, TRUE, <<>>))
Units364 == StringUnits("globals: use; declared: ")
Binaryjclcod4f_79(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units316, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units364)))
Logicaljclcod4f_80(s, ctx) ==
  LET r == Unaryjclcod4f_78(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_79(r.s, ctx)
Unaryjclcod4f_81(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units318, TRUE, <<>>))
Binaryjclcod4f_82(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units317, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units364)))
Logicaljclcod4f_83(s, ctx) ==
  LET r == Unaryjclcod4f_81(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_82(r.s, ctx)
Logicaljclcod4f_84(s, ctx) ==
  LET r == Logicaljclcod4f_80(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_83(r.s, ctx)
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1215, 1369>>, naming |-> [naming |-> "static", sfi |-> Units321, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_85(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_86(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units321, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_85(l1.s, ctx, Str(Units321))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  Assert(FALSE, "tla-ts can't call a function that its script names nowhere else")
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_5([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_61(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_75(i.s, i.ctx)
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_84(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 67, 108, 97, 115, 115, 69, 120, 112, 114, 101, 115, 115, 105, 111, 110>>, converted, {}, a, "checkClassExpression throws: ", ", at model.ts:34")
checkClassExpression == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 70, 117, 110, 99, 116, 105, 111, 110, 69, 120, 112, 114, 101, 115, 115, 105, 111, 110>>, converted, {}, a, "checkFunctionExpression throws: ", ", at model.ts:46")
checkFunctionExpression == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<101, 120, 112, 114, 101, 115, 115, 105, 111, 110, 78, 97, 109, 101, 115, 65, 114, 101, 76, 111, 99, 97, 108>>, converted.args)
expressionNamesAreLocal == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkClassExpression
        \/ checkFunctionExpression
Spec == /\ Init
        /\ [][Next]_vars
====
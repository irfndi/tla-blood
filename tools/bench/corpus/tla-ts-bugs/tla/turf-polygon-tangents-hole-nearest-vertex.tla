---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 43
Units1 == StringUnits("type")
Units13 == StringUnits("geometry")
Units16 == StringUnits("coordinates")
Units44 == StringUnits("features")
Units130 == StringUnits("Polygon")
Units171 == StringUnits("0")
Units172 == StringUnits("1")
Units173 == StringUnits("2")
Units174 == StringUnits("3")
Units175 == StringUnits("result")
Units177 == StringUnits("points")
Units226 == StringUnits("map")
Units351 == StringUnits("polygonTangents")
Arrayjclcod4f_1(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units172), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units431 == StringUnits("rings")
Objectjclcod4f_2(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1), Ok(o.s, Str(Units130))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units16), LocalValue(p1.s, 1, Units431)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_3(s, ctx) ==
  LET a1 == Arrayjclcod4f_1(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_2(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units432 == <<4588, 55407, 9, 20>>
Calljclcod4f_4(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units351, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units432, Val(c), Undefined, Argumentsjclcod4f_3(c.s, ctx), Units351)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units177, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_4(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_6(s, ctx, pos) ==
  LET r == LocalValue(s, 1, <<112>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units13), pos)
Units433 == <<4588, 55407, 10, 54>>
MemberValuejclcod4f_7(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units433) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units16), pos)
Units434 == <<4588, 55407, 10, 63>>
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == MemberValuejclcod4f_7(s, bodyCtx, Units434) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 175, 201>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_8(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrowjclcod4f_8(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
MemberValuejclcod4f_10(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units177) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units44), pos)
Units435 == <<4588, 55407, 10, 34>>
Memberjclcod4f_11(s, ctx) ==
  LET r == MemberValuejclcod4f_10(s, ctx, Units435) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units226), TRUE, Empty))
Units436 == <<4588, 55407, 10, 43>>
Units437 == StringUnits("points.features.map")
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units436, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx), Units437)
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units438 == StringUnits("JSON")
Units439 == StringUnits("stringify")
Memberjclcod4f_14(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units438, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units439), TRUE, Empty))
Units440 == <<4588, 55407, 10, 17>>
Units441 == StringUnits("JSON.stringify")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units440, Val(c).f, Val(c).this, Argumentsjclcod4f_13(c.s, ctx), Units441)
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_15(q1.s, ctx))), Val(q1))
Declarationsjclcod4f_17(s, ctx) ==
  LET b1 == [s EXCEPT !.frame[2] = Empty] IN
  b1
Blockjclcod4f_18(s, ctx) ==
  Statementsjclcod4f_16(Declarationsjclcod4f_17(s, ctx), ctx)
Units442 == StringUnits("error")
Units443 == StringUnits("name")
MemberValuejclcod4f_19(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units442) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units443), pos)
Units444 == <<4588, 55407, 12, 18>>
Statementsjclcod4f_20(s, ctx) ==
  StatementResult(ReturnValueThen(MemberValuejclcod4f_19(s, ctx, Units444)), Empty)
Tryjclcod4f_21(s, ctx) ==
  LET r == Blockjclcod4f_18(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_20(LocalInitialize(r.s, 3, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_22(s, ctx) ==
  StatementResult(Tryjclcod4f_21(s, ctx), Empty)
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
Units445 == StringUnits("view")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 253>>, naming |-> [naming |-> "static", sfi |-> Units445, inferred |-> Empty], bare |-> FALSE]
Instantiatejclcod4f_23(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units445), <<>>), "FunctionDeclaration", f.v), f.v)
Units446 == StringUnits("tested")
Units447 == StringUnits("expected")
Units448 == StringUnits("courtyard")
Units449 == StringUnits("solid")
Units450 == StringUnits("sameSightLines")
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units446, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units175, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units447, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units446, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_29(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units172), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_30(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units172), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_31(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units172), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_33(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Arrayjclcod4f_29(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units172), Arrayjclcod4f_30(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units173), Arrayjclcod4f_31(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units174), Arrayjclcod4f_29(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Arrayjclcod4f_34(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units172), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_35(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units172), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_36(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units172), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_37(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units172), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_39(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Arrayjclcod4f_34(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units172), Arrayjclcod4f_35(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units173), Arrayjclcod4f_36(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units174), Arrayjclcod4f_37(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(<<52>>), Arrayjclcod4f_34(e4.s, ctx)) IN IF IsAbrupt(e5) THEN e5 ELSE
  Ok(e5.s, 5))
Arrayjclcod4f_40(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Arrayjclcod4f_33(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units172), Arrayjclcod4f_39(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_41(s, ctx) ==
  LET a1 == Arrayjclcod4f_40(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units451 == <<4588, 55407, 18, 19>>
Calljclcod4f_42(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units445, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units451, Val(c), Undefined, Argumentsjclcod4f_41(c.s, ctx), Units445)
Argumentsjclcod4f_43(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_42(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units452 == StringUnits("String")
Units453 == <<4588, 55407, 18, 12>>
Calljclcod4f_44(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units452, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units453, Val(c), Undefined, Argumentsjclcod4f_43(c.s, ctx), Units452)
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units175, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_44(t.s, ctx)))
Units454 == StringUnits("[[0,8],[8,0]]")
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units447, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units454)))
Statementsjclcod4f_47(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_45(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_46(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 254, 396>>, naming |-> [naming |-> "static", sfi |-> Units448, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units448, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units448))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_56(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units171), Arrayjclcod4f_33(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_57(s, ctx) ==
  LET a1 == Arrayjclcod4f_56(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units455 == <<4588, 55407, 24, 19>>
Calljclcod4f_58(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units445, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units455, Val(c), Undefined, Argumentsjclcod4f_57(c.s, ctx), Units445)
Argumentsjclcod4f_59(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_58(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units456 == <<4588, 55407, 24, 12>>
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units452, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units456, Val(c), Undefined, Argumentsjclcod4f_59(c.s, ctx), Units452)
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units175, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_60(t.s, ctx)))
Statementsjclcod4f_63(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_61(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_46(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 397, 506>>, naming |-> [naming |-> "static", sfi |-> Units449, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_64(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_65(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units449, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_64(l1.s, ctx, Str(Units449))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_66(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units446, TRUE, <<>>))
Binaryjclcod4f_67(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units175, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units447, TRUE, <<>>))
Logicaljclcod4f_68(s, ctx) ==
  LET r == Unaryjclcod4f_66(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_67(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 507, 542>>, naming |-> [naming |-> "static", sfi |-> Units450, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_69(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_70(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units450, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_69(l1.s, ctx, Str(Units450))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_47(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_63(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_68(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 111, 117, 114, 116, 121, 97, 114, 100>>, converted, {})
courtyard == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 111, 108, 105, 100>>, converted, {})
solid == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 97, 109, 101, 83, 105, 103, 104, 116, 76, 105, 110, 101, 115>>, converted.args)
sameSightLines == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ courtyard
        \/ solid
Spec == /\ Init
        /\ [][Next]_vars
====
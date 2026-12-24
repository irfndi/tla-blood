---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 52
LoopBasejclcod4f == 27
Units5 == StringUnits("TerraRoute")
Units39 == StringUnits("i")
Units113 == StringUnits("coordinates")
Units146 == StringUnits("features")
Units149 == StringUnits("geometry")
Units196 == StringUnits("buildRouteGraph")
Units206 == StringUnits("type")
Units207 == StringUnits("FeatureCollection")
Units229 == StringUnits("expandRouteGraph")
Units381 == StringUnits("path")
Units389 == StringUnits("LineString")
Objectnve86xys_1110(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Units390 == StringUnits("Feature")
Units391 == StringUnits("properties")
Units392 == StringUnits("getRoute")
Units521 == StringUnits("0")
Units522 == StringUnits("1")
Arrayjclcod4f_2(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units521), LocalValue(a.s, 1, <<120>>)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units522), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units523 == StringUnits("Point")
Objectjclcod4f_3(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units206), Ok(o.s, Str(Units523))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units113), Arrayjclcod4f_2(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Objectjclcod4f_4(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units206), Ok(o.s, Str(Units390))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units391), Objectnve86xys_1110(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units149), Objectjclcod4f_3(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Statementsjclcod4f_5(s, ctx) ==
  StatementResult(ReturnValueThen(Objectjclcod4f_4(s, ctx)), Empty)
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_5(s, bodyCtx)
Units524 == StringUnits("point")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 125>>, naming |-> [naming |-> "static", sfi |-> Units524, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_6(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units524), <<>>), "FunctionDeclaration", f.v), f.v)
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Arrayjclcod4f_2(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 217, 227>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_8(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrowjclcod4f_8(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_10(s, ctx) ==
  LET r == LocalValue(s, 1, <<120, 115>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(<<109, 97, 112>>), TRUE, Empty))
Units525 == <<4588, 55407, 12, 58>>
Units526 == StringUnits("xs.map")
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units525, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx), Units526)
Objectjclcod4f_12(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units206), Ok(o.s, Str(Units389))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units113), GetValueThen(Calljclcod4f_11(p1.s, ctx))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units149, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Objectjclcod4f_12(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_15(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units206), Ok(o.s, Str(Units390))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units391), Objectnve86xys_1110(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units149), LocalValue(p2.s, 2, Units149)) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Arrayjclcod4f_16(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units521), Objectjclcod4f_15(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_17(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units206), Ok(o.s, Str(Units207))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units146), Arrayjclcod4f_16(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Statementsjclcod4f_18(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_13(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(ReturnValueThen(Objectjclcod4f_17(q1.s, ctx)), Val(q1))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_18(s, bodyCtx)
Units527 == StringUnits("line")
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 126, 332>>, naming |-> [naming |-> "static", sfi |-> Units527, inferred |-> Empty], bare |-> FALSE]
Instantiatejclcod4f_19(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units527), <<>>), "FunctionDeclaration", f.v), f.v)
Units528 == <<4588, 55407, 17, 18>>
Newjclcod4f_20(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units528, Val(r), Ok(r.s, <<>>), Units5)
Units529 == StringUnits("router")
Declarejclcod4f_21(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units529, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_20(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_22(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units521), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units522), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(<<50>>), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_23(s, ctx) ==
  LET a1 == Arrayjclcod4f_22(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units530 == <<4588, 55407, 18, 26>>
Calljclcod4f_24(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units527, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units530, Val(c), Undefined, Argumentsjclcod4f_23(c.s, ctx), Units527)
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_26(s, ctx) ==
  LET r == LocalValue(s, 2, Units529) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units196), TRUE, Empty))
Units531 == <<4588, 55407, 18, 10>>
Units532 == StringUnits("router.buildRouteGraph")
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_26(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units531, Val(c).f, Val(c).this, Argumentsjclcod4f_25(c.s, ctx), Units532)
Units533 == <<4588, 55407, 19, 19>>
Calljclcod4f_28(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units524, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units533, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units524)
Units534 == <<4588, 55407, 19, 29>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units524, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units534, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units524)
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_29(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_31(s, ctx) ==
  LET r == LocalValue(s, 2, Units529) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units392), TRUE, Empty))
Units535 == <<4588, 55407, 19, 10>>
Units536 == StringUnits("router.getRoute")
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units535, Val(c).f, Val(c).this, Argumentsjclcod4f_30(c.s, ctx), Units536)
Arrayjclcod4f_33(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units521), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units522), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == Arrayjclcod4f_33(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units537 == <<4588, 55407, 20, 26>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units527, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units537, Val(c), Undefined, Argumentsjclcod4f_34(c.s, ctx), Units527)
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units538 == <<4588, 55407, 20, 10>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_26(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units538, Val(c).f, Val(c).this, Argumentsjclcod4f_36(c.s, ctx), Units532)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units539 == <<4588, 55407, 21, 51>>
Calljclcod4f_39(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units524, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units539, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units524)
Units540 == <<4588, 55407, 21, 61>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units524, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units540, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units524)
Argumentsjclcod4f_41(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_40(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units541 == <<4588, 55407, 21, 42>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units541, Val(c).f, Val(c).this, Argumentsjclcod4f_41(c.s, ctx), Units536)
Units542 == StringUnits("count")
Binaryjclcod4f_44(s, ctx) ==
  LET r == LocalValue(s, 4, Units39) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", LocalValue(r.s, 1, Units542))
Updatejclcod4f_45(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(4, FALSE, Units39, TRUE)))
Declarejclcod4f_46(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, FALSE, Units39, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_47(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_46([s EXCEPT !.frame[4] = Empty], ctx)))
Arrayjclcod4f_48(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units521), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units522), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_49(s, ctx) ==
  LET a1 == Arrayjclcod4f_48(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units543 == <<4588, 55407, 22, 27>>
Calljclcod4f_50(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units527, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units543, Val(c), Undefined, Argumentsjclcod4f_49(c.s, ctx), Units527)
Argumentsjclcod4f_51(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_50(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_52(s, ctx) ==
  LET r == LocalValue(s, 2, Units529) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units229), TRUE, Empty))
Units544 == <<4588, 55407, 22, 10>>
Units545 == StringUnits("router.expandRouteGraph")
Calljclcod4f_53(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_52(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units544, Val(c).f, Val(c).this, Argumentsjclcod4f_51(c.s, ctx), Units545)
Units546 == <<4588, 55407, 23, 32>>
Calljclcod4f_54(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units524, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units546, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units524)
Units547 == <<4588, 55407, 23, 42>>
Calljclcod4f_55(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units524, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units547, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units524)
Argumentsjclcod4f_56(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_54(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_55(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units548 == <<4588, 55407, 23, 23>>
Calljclcod4f_58(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units548, Val(c).f, Val(c).this, Argumentsjclcod4f_56(c.s, ctx), Units536)
Declarejclcod4f_59(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units381, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_58(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_60(s, ctx) ==
  LET r == LocalValue(s, 3, Units381) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Null))
MemberValuejclcod4f_61(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units381) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units149), pos)
Units549 == <<4588, 55407, 24, 55>>
MemberValuejclcod4f_62(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_61(s, ctx, Units549) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units113), pos)
Units550 == <<4588, 55407, 24, 64>>
Argumentsjclcod4f_63(s, ctx) ==
  LET a1 == MemberValuejclcod4f_62(s, ctx, Units550) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units551 == StringUnits("JSON")
Units552 == StringUnits("stringify")
Memberjclcod4f_64(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units551, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units552), TRUE, Empty))
Units553 == <<4588, 55407, 24, 40>>
Units554 == StringUnits("JSON.stringify")
Calljclcod4f_65(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_64(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units553, Val(c).f, Val(c).this, Argumentsjclcod4f_63(c.s, ctx), Units554)
Units555 == StringUnits("null")
Conditionaljclcod4f_66(s, ctx) ==
  LET r == Binaryjclcod4f_60(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units555)) ELSE GetValueThen(Calljclcod4f_65(r.s, ctx))
Statementsjclcod4f_67(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_21(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_27(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_32(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_38(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Forjclcod4f_47(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(GetValueThen(Calljclcod4f_53(q5.s, ctx)), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Declarejclcod4f_59(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  StatementResult(ReturnValueThen(Conditionaljclcod4f_66(q7.s, ctx)), Val(q7))
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_67(s, bodyCtx)
Units556 == StringUnits("route")
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 333, 763>>, naming |-> [naming |-> "static", sfi |-> Units556, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_68(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units556), <<>>), "FunctionDeclaration", f.v), f.v)
Units557 == StringUnits("tested")
Units558 == StringUnits("result")
Units559 == StringUnits("expected")
Units560 == StringUnits("afterWrap")
Units561 == StringUnits("beforeWrap")
Units562 == StringUnits("routeMatchesLine")
Declarejclcod4f_70(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units557, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_71(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units558, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_72(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units559, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_73(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units557, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units563 == <<4588, 55407, 29, 12>>
Calljclcod4f_74(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units556, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units563, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 254, m |-> <<>>, e |-> 0])>>), Units556)
Assignjclcod4f_75(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units558, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_74(t.s, ctx)))
Units564 == StringUnits("[[2,0],[1,0],[0,0]]")
Assignjclcod4f_76(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units559, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units564)))
Statementsjclcod4f_77(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_73(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_75(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_76(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 764, 848>>, naming |-> [naming |-> "static", sfi |-> Units560, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_78(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_79(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units560, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_78(l1.s, ctx, Str(Units560))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units565 == <<4588, 55407, 35, 12>>
Calljclcod4f_81(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units556, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units565, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units556)
Assignjclcod4f_82(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units558, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_81(t.s, ctx)))
Statementsjclcod4f_84(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_73(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_82(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_76(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 849, 931>>, naming |-> [naming |-> "static", sfi |-> Units561, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_85(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_86(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units561, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_85(l1.s, ctx, Str(Units561))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_87(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units557, TRUE, <<>>))
Binaryjclcod4f_88(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units558, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units559, TRUE, <<>>))
Logicaljclcod4f_89(s, ctx) ==
  LET r == Unaryjclcod4f_87(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_88(r.s, ctx)
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 932, 967>>, naming |-> [naming |-> "static", sfi |-> Units562, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_90(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_91(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units562, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_90(l1.s, ctx, Str(Units562))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1), Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_77(i.s, i.ctx)
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_84(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_89(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_44(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == GetValueThen(Calljclcod4f_43(r.s, ctx)) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_45(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 102, 116, 101, 114, 87, 114, 97, 112>>, converted, {}, a, "afterWrap throws: ", ", at model.ts:27")
afterWrap == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<98, 101, 102, 111, 114, 101, 87, 114, 97, 112>>, converted, {}, a, "beforeWrap throws: ", ", at model.ts:33")
beforeWrap == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 111, 117, 116, 101, 77, 97, 116, 99, 104, 101, 115, 76, 105, 110, 101>>, converted.args)
routeMatchesLine == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ afterWrap
        \/ beforeWrap
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1693
Units24 == StringUnits("length")
Units136 == StringUnits("0")
Units138 == StringUnits("1")
Units139 == StringUnits("2")
Units286 == StringUnits("line")
Units306 == StringUnits("join")
Units318 == StringUnits("path")
Units361 == StringUnits("m")
Units400 == StringUnits("quadratic")
Units416 == StringUnits("l")
Units419 == StringUnits("points")
Units433 == StringUnits("type")
Units434 == StringUnits("point")
Units435 == StringUnits("segments")
Units440 == StringUnits("geo")
Units503 == StringUnits(",")
Units1346 == StringUnits("simplify")
Arraynve86xys_1615(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units136), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units138), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arraynve86xys_1620(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units136), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units138), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units1918 == StringUnits("expected")
Units2637 == StringUnits("q")
Units3027 == StringUnits("result")
Units4893 == StringUnits("stroke")
Units8203 == StringUnits("tested")
Units8204 == StringUnits("endpoint")
Units8205 == StringUnits("afterLine")
Units8206 == StringUnits("curveOnly")
Units8207 == StringUnits("keepsEnd")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8203, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3027, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1918, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units136), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units138), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units136), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units138), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == Arraynve86xys_1620(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrayjclcod4f_6(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Arrayjclcod4f_7(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units8208 == <<4588, 55407, 8, 35>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units400, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8208, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units400)
Objectjclcod4f_10(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units433), Ok(o.s, Str(Units2637))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units440), GetValueThen(Calljclcod4f_9(p1.s, ctx))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Units8209 == StringUnits("curve")
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units8209, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Objectjclcod4f_10(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_13(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units433), Ok(o.s, Str(Units361))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units434), Arraynve86xys_1615(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == Arraynve86xys_1615(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arraynve86xys_1620(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units8210 == <<4588, 55407, 10, 61>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units286, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8210, Val(c), Undefined, Argumentsjclcod4f_16(c.s, ctx), Units286)
Objectjclcod4f_18(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units433), Ok(o.s, Str(Units416))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units440), GetValueThen(Calljclcod4f_17(p1.s, ctx))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Arrayjclcod4f_19(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units136), Objectjclcod4f_13(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units138), Objectjclcod4f_18(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units139), LocalValue(e2.s, 2, Units8209)) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == Arrayjclcod4f_19(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units8211 == <<4588, 55407, 10, 7>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units318, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8211, Val(c), Undefined, Argumentsjclcod4f_20(c.s, ctx), Units318)
Objectjclcod4f_23(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units433), Ok(o.s, Str(Units361))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units434), Arraynve86xys_1620(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Arrayjclcod4f_24(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units136), Objectjclcod4f_23(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units138), LocalValue(e1.s, 2, Units8209)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == Arrayjclcod4f_24(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units8212 == <<4588, 55407, 11, 7>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units318, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8212, Val(c), Undefined, Argumentsjclcod4f_25(c.s, ctx), Units318)
Units8213 == StringUnits("withLine")
Conditionaljclcod4f_27(s, ctx) ==
  LET r == LocalValue(s, 1, Units8213) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_21(r.s, ctx)) ELSE GetValueThen(Calljclcod4f_26(r.s, ctx))
Declarejclcod4f_28(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units4893, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_27(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units4893) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units8214 == <<4588, 55407, 12, 20>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1346, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8214, Val(c), Undefined, Argumentsjclcod4f_29(c.s, ctx), Units1346)
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_30(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units435), pos)
Units8215 == <<4588, 55407, 12, 37>>
Declarejclcod4f_32(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units435, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_31(l1.s, ctx, Units8215)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_33(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units435) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units24), pos)
Units8216 == <<4588, 55407, 13, 36>>
Binaryjclcod4f_34(s, ctx) ==
  LET r == MemberValuejclcod4f_33(s, ctx, Units8216) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Memberjclcod4f_35(s, ctx) ==
  LET r == LocalValue(s, 4, Units435) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Binaryjclcod4f_34(r.s, ctx))
MemberValuejclcod4f_36(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units440), pos)
Units8217 == <<4588, 55407, 13, 48>>
MemberValuejclcod4f_37(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_36(s, ctx, Units8217) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units419), pos)
Units8218 == <<4588, 55407, 13, 52>>
Declarejclcod4f_38(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units419, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_37(l1.s, ctx, Units8218)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_39(s, ctx, pos) ==
  LET r == LocalValue(s, 5, Units419) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units24), pos)
Units8219 == <<4588, 55407, 14, 24>>
Binaryjclcod4f_40(s, ctx) ==
  LET r == MemberValuejclcod4f_39(s, ctx, Units8219) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Memberjclcod4f_41(s, ctx) ==
  LET r == LocalValue(s, 5, Units419) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Binaryjclcod4f_40(r.s, ctx))
Memberjclcod4f_42(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_41(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units306), TRUE, Empty))
Units8220 == <<4588, 55407, 14, 36>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_42(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units8220, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units503)>>))
Statementsjclcod4f_44(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_11(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_28(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_32(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_38(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_43(q4.s, ctx))), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_44(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 408>>, naming |-> [naming |-> "static", sfi |-> Units8204, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8204, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units8204))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_47(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8203, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units8221 == <<4588, 55407, 19, 12>>
Calljclcod4f_48(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units8204, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8221, Val(c), Undefined, Ok(c.s, <<True>>), Units8204)
Assignjclcod4f_49(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3027, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_48(t.s, ctx)))
Units8222 == StringUnits("5,2")
Assignjclcod4f_50(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1918, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units8222)))
Statementsjclcod4f_51(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_47(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_49(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_50(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 409, 481>>, naming |-> [naming |-> "static", sfi |-> Units8205, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8205, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_52(l1.s, ctx, Str(Units8205))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units8223 == <<4588, 55407, 25, 12>>
Calljclcod4f_55(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units8204, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units8223, Val(c), Undefined, Ok(c.s, <<False>>), Units8204)
Assignjclcod4f_56(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3027, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_55(t.s, ctx)))
Statementsjclcod4f_58(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_47(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_56(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_50(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 482, 555>>, naming |-> [naming |-> "static", sfi |-> Units8206, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_59(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_60(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8206, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_59(l1.s, ctx, Str(Units8206))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_61(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units8203, TRUE, <<>>))
Binaryjclcod4f_62(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3027, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1918, TRUE, <<>>))
Logicaljclcod4f_63(s, ctx) ==
  LET r == Unaryjclcod4f_61(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_62(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 556, 591>>, naming |-> [naming |-> "static", sfi |-> Units8207, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_64(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_65(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8207, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_64(l1.s, ctx, Str(Units8207))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_51(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_58(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_63(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 102, 116, 101, 114, 76, 105, 110, 101>>, converted, {})
afterLine == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 117, 114, 118, 101, 79, 110, 108, 121>>, converted, {})
curveOnly == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 69, 110, 100>>, converted.args)
keepsEnd == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ afterLine
        \/ curveOnly
Spec == /\ Init
        /\ [][Next]_vars
====
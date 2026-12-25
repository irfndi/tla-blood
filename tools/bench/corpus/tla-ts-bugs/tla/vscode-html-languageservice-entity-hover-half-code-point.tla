---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1163
Units661 == StringUnits("TextDocument")
Objectglqw9mvt_118(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Units759 == StringUnits("line")
Units762 == StringUnits("character")
Units765 == StringUnits("create")
Units887 == StringUnits("result")
Arraynqq2vdeq_948(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units1493 == StringUnits("html")
Units486 == StringUnits("text")
Units508 == StringUnits("contents")
Units1675 == StringUnits("String")
Units1981 == StringUnits("document")
Units560 == StringUnits("slice")
Units2554 == StringUnits("hover")
Units8155 == StringUnits("&")
Units3042 == StringUnits("'")
Units11814 == StringUnits("lastIndexOf")
Units11847 == StringUnits("HTMLHover")
Units3132 == StringUnits("dataManager")
Units11909 == StringUnits("U+")
Units11920 == StringUnits("getEntityHover")
Units12038 == StringUnits("doHover")
Units12066 == StringUnits("indexOf")
Units5229 == StringUnits("HTMLDataManager")
Units513 == StringUnits("parse")
Units3070 == StringUnits("HTMLParser")
Units12072 == StringUnits("astral")
Units12073 == StringUnits("basic")
Units12074 == StringUnits("didCheckAstralEntity")
Units12075 == StringUnits("didCheckBasicEntity")
Units12076 == StringUnits("htmlHover")
Units12077 == StringUnits("htmlParser")
Units12078 == StringUnits("checkAstralEntity")
Units12079 == StringUnits("checkBasicEntity")
Units12080 == StringUnits("hoverNamesCodePoint")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12072, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12073, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12074, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12075, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units12081 == StringUnits("facts")
MemberValuejclcod4f_6(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units12081, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units5229), pos)
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == Objectglqw9mvt_118(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units12082 == <<4588, 55407, 11, 31>>
Units12083 == <<4588, 55407, 11, 21>>
Units12084 == StringUnits("facts.HTMLDataManager")
Newjclcod4f_9(s, ctx) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units12082) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units12083, Val(r), Argumentsjclcod4f_8(r.s, ctx), Units12084)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3132, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_9(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_11(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units2554, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units11847), pos)
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == Objectglqw9mvt_118(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == IdentifierValue(a1.s, ctx.lex, Units3132, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units12085 == <<4588, 55407, 12, 29>>
Units12086 == <<4588, 55407, 12, 19>>
Units12087 == StringUnits("hover.HTMLHover")
Newjclcod4f_14(s, ctx) ==
  LET r == MemberValuejclcod4f_11(s, ctx, Units12085) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units12086, Val(r), Argumentsjclcod4f_13(r.s, ctx), Units12087)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12076, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_14(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units12088 == StringUnits("parser")
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units12088, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units3070), pos)
Argumentsjclcod4f_17(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units3132, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units12089 == <<4588, 55407, 13, 31>>
Units12090 == <<4588, 55407, 13, 20>>
Units12091 == StringUnits("parser.HTMLParser")
Newjclcod4f_18(s, ctx) ==
  LET r == MemberValuejclcod4f_16(s, ctx, Units12089) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units12090, Val(r), Argumentsjclcod4f_17(r.s, ctx), Units12091)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12077, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_18(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units12092 == StringUnits("file:///site/index.html")
Argumentsjclcod4f_20(s, ctx) ==
  LET a4 == LocalValue(s, 1, Units1493) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units12092), Str(Units1493), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a4)>>)
Units12093 == StringUnits("types")
MemberValuejclcod4f_21(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units12093, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units661), pos)
Units12094 == <<4588, 55407, 16, 26>>
Memberjclcod4f_22(s, ctx) ==
  LET r == MemberValuejclcod4f_21(s, ctx, Units12094) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units765), TRUE, Empty))
Units12095 == <<4588, 55407, 16, 39>>
Units12096 == StringUnits("types.TextDocument.create")
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12095, Val(c).f, Val(c).this, Argumentsjclcod4f_20(c.s, ctx), Units12096)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units1981, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_23(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 1, Units1493) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units12066), TRUE, Empty))
Units12097 == <<4588, 55407, 17, 73>>
Units12098 == StringUnits("html.indexOf")
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12097, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units8155)>>), Units12098)
Binaryjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Objectjclcod4f_28(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units759), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units762), Binaryjclcod4f_27(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units1493) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arraynqq2vdeq_948(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_31(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units12077, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units513), TRUE, Empty))
Units12099 == <<4588, 55407, 17, 104>>
Units12100 == StringUnits("htmlParser.parse")
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12099, Val(c).f, Val(c).this, Argumentsjclcod4f_30(c.s, ctx), Units12100)
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units1981) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_28(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == GetValueThen(Calljclcod4f_32(a2.s, ctx)) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Memberjclcod4f_34(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units12076, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units12038), TRUE, Empty))
Units12101 == <<4588, 55407, 17, 28>>
Units12102 == StringUnits("htmlHover.doHover")
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12101, Val(c).f, Val(c).this, Argumentsjclcod4f_33(c.s, ctx), Units12102)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units887, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_35(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_37(s, ctx) ==
  LET r == LocalValue(s, 3, Units887) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Null))
MemberValuejclcod4f_38(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units887) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units508), pos)
Units12103 == <<4588, 55407, 18, 53>>
Argumentsjclcod4f_39(s, ctx) ==
  LET a1 == MemberValuejclcod4f_38(s, ctx, Units12103) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units12104 == <<4588, 55407, 18, 39>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1675, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12104, Val(c), Undefined, Argumentsjclcod4f_39(c.s, ctx), Units1675)
Conditionaljclcod4f_41(s, ctx) ==
  LET r == Binaryjclcod4f_37(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(<<>>)) ELSE GetValueThen(Calljclcod4f_40(r.s, ctx))
Declarejclcod4f_42(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units486, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_41(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_43(s, ctx) ==
  LET r == LocalValue(s, 4, Units486) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units12066), TRUE, Empty))
Units12105 == <<4588, 55407, 19, 26>>
Units12106 == StringUnits("text.indexOf")
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_43(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12105, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units11909)>>), Units12106)
Memberjclcod4f_45(s, ctx) ==
  LET r == LocalValue(s, 4, Units486) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units11814), TRUE, Empty))
Units12107 == <<4588, 55407, 19, 46>>
Units12108 == StringUnits("text.lastIndexOf")
Calljclcod4f_46(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_45(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12107, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3042)>>), Units12108)
Argumentsjclcod4f_47(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_44(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_46(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_48(s, ctx) ==
  LET r == LocalValue(s, 4, Units486) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units560), TRUE, Empty))
Units12109 == <<4588, 55407, 19, 15>>
Units12110 == StringUnits("text.slice")
Calljclcod4f_49(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_48(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12109, Val(c).f, Val(c).this, Argumentsjclcod4f_47(c.s, ctx), Units12110)
Statementsjclcod4f_50(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_24(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_36(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_42(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_49(q3.s, ctx))), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_50(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 359>>, naming |-> [naming |-> "static", sfi |-> Units11920, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units11920, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units11920))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_53(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12074, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units12111 == <<4588, 55407, 24, 12>>
Units12112 == StringUnits("<p>&Aopf;</p>")
Calljclcod4f_54(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units11920, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12111, Val(c), Undefined, Ok(c.s, <<Str(Units12112)>>), Units11920)
Assignjclcod4f_55(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12072, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_54(t.s, ctx)))
Statementsjclcod4f_56(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_53(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_55(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 360, 443>>, naming |-> [naming |-> "static", sfi |-> Units12078, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_57(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_58(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12078, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_57(l1.s, ctx, Str(Units12078))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_59(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12075, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units12113 == <<4588, 55407, 29, 11>>
Units12114 == StringUnits("<p>&copy;</p>")
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units11920, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12113, Val(c), Undefined, Ok(c.s, <<Str(Units12114)>>), Units11920)
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12073, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_60(t.s, ctx)))
Statementsjclcod4f_62(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_59(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_61(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 444, 525>>, naming |-> [naming |-> "static", sfi |-> Units12079, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_63(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_64(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12079, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_63(l1.s, ctx, Str(Units12079))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_65(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units12074, TRUE, <<>>))
Units12115 == StringUnits("U+1D538")
Binaryjclcod4f_66(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units12072, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units12115)))
Logicaljclcod4f_67(s, ctx) ==
  LET r == Unaryjclcod4f_65(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_66(r.s, ctx)
Unaryjclcod4f_68(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units12075, TRUE, <<>>))
Units12116 == StringUnits("U+00A9")
Binaryjclcod4f_69(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units12073, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units12116)))
Logicaljclcod4f_70(s, ctx) ==
  LET r == Unaryjclcod4f_68(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_69(r.s, ctx)
Logicaljclcod4f_71(s, ctx) ==
  LET r == Logicaljclcod4f_67(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_70(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 526, 628>>, naming |-> [naming |-> "static", sfi |-> Units12080, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_72(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_73(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12080, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_72(l1.s, ctx, Str(Units12080))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_56(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_62(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_71(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 115, 116, 114, 97, 108, 69, 110, 116, 105, 116, 121>>, converted, {}, a, "checkAstralEntity throws: ", ", at model.ts:22")
checkAstralEntity == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 66, 97, 115, 105, 99, 69, 110, 116, 105, 116, 121>>, converted, {}, a, "checkBasicEntity throws: ", ", at model.ts:27")
checkBasicEntity == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<104, 111, 118, 101, 114, 78, 97, 109, 101, 115, 67, 111, 100, 101, 80, 111, 105, 110, 116>>, converted.args)
hoverNamesCodePoint == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkAstralEntity
        \/ checkBasicEntity
Spec == /\ Init
        /\ [][Next]_vars
====
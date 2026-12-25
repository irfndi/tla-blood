---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 61
Units3 == StringUnits("item")
Units4 == StringUnits("length")
Units18 == StringUnits("items")
Units27 == StringUnits("type")
Units45 == StringUnits("String")
Units90 == StringUnits(".")
Units102 == StringUnits("undefined")
Units132 == StringUnits("name")
Units222 == StringUnits("toString")
Units354 == StringUnits("rules")
Units522 == StringUnits("selector")
Units585 == StringUnits("combinator")
Units616 == StringUnits("ClassName")
Units731 == StringUnits("nestedRule")
Units866 == StringUnits("createParser")
Units884 == StringUnits("render")
Units1081 == StringUnits("tested")
Units1082 == StringUnits("codePoint")
Units1083 == StringUnits("readClassCodePoint")
Units1084 == StringUnits("checkAstralEscape")
Units1085 == StringUnits("checkAstralLiteral")
Units1086 == StringUnits("checkEscapedAncestor")
Units1087 == StringUnits("escapesDecodeToTheirCodePoint")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1081, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1082, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_4(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units522) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1088 == <<4588, 55407, 7, 16>>
Calljclcod4f_5(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units866, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1088, Val(c), Undefined, Ok(c.s, <<>>), Units866)
Units1089 == <<4588, 55407, 7, 30>>
Calljclcod4f_6(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_5(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1089, Val(c).f, Val(c).this, Argumentsjclcod4f_4(c.s, ctx))
MemberValuejclcod4f_7(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units354), pos)
Units1090 == <<4588, 55407, 7, 41>>
Memberjclcod4f_8(s, ctx) ==
  LET r == MemberValuejclcod4f_7(s, ctx, Units1090) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_9(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units18), pos)
Units1091 == <<4588, 55407, 7, 50>>
Memberjclcod4f_10(s, ctx) ==
  LET r == MemberValuejclcod4f_9(s, ctx, Units1091) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units3, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Memberjclcod4f_10(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_12(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units3) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units27), pos)
Units1092 == <<4588, 55407, 8, 15>>
Binaryjclcod4f_13(s, ctx) ==
  LET r == MemberValuejclcod4f_12(s, ctx, Units1092) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units616)))
MemberValuejclcod4f_14(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units3) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units132), pos)
Units1093 == <<4588, 55407, 8, 44>>
Units1094 == StringUnits("codePointAt")
Memberjclcod4f_15(s, ctx) ==
  LET r == MemberValuejclcod4f_14(s, ctx, Units1093) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1094), TRUE, Empty))
Units1095 == <<4588, 55407, 8, 49>>
Units1096 == StringUnits("item.name.codePointAt")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1095, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units1096)
Logicaljclcod4f_17(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ~IsNullish(Val(r)) THEN r ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))
Memberjclcod4f_18(s, ctx) ==
  LET r == Logicaljclcod4f_17(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units222), TRUE, Empty))
Units1097 == <<4588, 55407, 8, 70>>
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1097, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 16, m |-> <<>>, e |-> 0])>>))
Units1098 == <<4588, 55407, 8, 90>>
Conditionaljclcod4f_21(s, ctx) ==
  LET r == Binaryjclcod4f_13(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_19(r.s, ctx)) ELSE MemberValuejclcod4f_12(r.s, ctx, Units1098)
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_11(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(ReturnValueThen(Conditionaljclcod4f_21(q1.s, ctx)), Val(q1))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 179>>, naming |-> [naming |-> "static", sfi |-> Units1083, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1083, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_23(l1.s, ctx, Str(Units1083))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1081, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1099 == <<4588, 55407, 13, 15>>
Units1100 == StringUnits(".\\1F600 ")
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1083, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1099, Val(c), Undefined, Ok(c.s, <<Str(Units1100)>>), Units1083)
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1082, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_26(t.s, ctx)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_25(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_27(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 180, 252>>, naming |-> [naming |-> "static", sfi |-> Units1084, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1084, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units1084))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1101 == StringUnits("fromCodePoint")
Memberjclcod4f_32(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units45, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1101), TRUE, Empty))
Units1102 == <<4588, 55407, 18, 47>>
Units1103 == StringUnits("String.fromCodePoint")
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1102, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 128512, m |-> <<>>, e |-> 0])>>), Units1103)
Binaryjclcod4f_34(s, ctx) ==
  LET r == Ok(s, Str(Units90)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_33(r.s, ctx)))
Argumentsjclcod4f_35(s, ctx) ==
  LET a1 == Binaryjclcod4f_34(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1104 == <<4588, 55407, 18, 15>>
Calljclcod4f_36(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1083, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1104, Val(c), Undefined, Argumentsjclcod4f_35(c.s, ctx), Units1083)
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1082, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_36(t.s, ctx)))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_25(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_37(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 253, 349>>, naming |-> [naming |-> "static", sfi |-> Units1085, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1085, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units1085))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1105 == <<4588, 55407, 23, 17>>
Calljclcod4f_42(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units866, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1105, Val(c), Undefined, Ok(c.s, <<>>), Units866)
Units1106 == StringUnits("parse")
Declarejclcod4f_43(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1106, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_42(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1107 == <<4588, 55407, 24, 22>>
Units1108 == StringUnits(".\\1F600  .x")
Calljclcod4f_44(s, ctx) ==
  LET c == LocalValue(s, 1, Units1106) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1107, Val(c), Undefined, Ok(c.s, <<Str(Units1108)>>), Units1106)
Argumentsjclcod4f_45(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_44(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1109 == <<4588, 55407, 24, 15>>
Calljclcod4f_46(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units884, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1109, Val(c), Undefined, Argumentsjclcod4f_45(c.s, ctx), Units884)
Units1110 == StringUnits("css")
Declarejclcod4f_47(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units1110, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_46(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_48(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units1110) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1111 == <<4588, 55407, 25, 17>>
Calljclcod4f_49(s, ctx) ==
  LET c == LocalValue(s, 1, Units1106) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1111, Val(c), Undefined, Argumentsjclcod4f_48(c.s, ctx), Units1106)
MemberValuejclcod4f_50(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_49(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units354), pos)
Units1112 == <<4588, 55407, 25, 28>>
Declarejclcod4f_51(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units354, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_50(l1.s, ctx, Units1112)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_52(s, ctx) ==
  LET r == LocalValue(s, 3, Units354) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Units1113 == StringUnits("parent")
Declarejclcod4f_53(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units1113, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Memberjclcod4f_52(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Optionaljclcod4f_54(s, ctx) ==
  LET r == LocalValue(s, 4, Units1113) IN IF IsAbrupt(r) THEN r ELSE IF IsNullish(Val(r)) THEN Abrupt(r.s, Completion("nullish", Undefined, Empty)) ELSE r
MemberValuejclcod4f_55(s, ctx, pos) ==
  LET r == Optionaljclcod4f_54(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units731), pos)
Units1114 == <<4588, 55407, 27, 25>>
Chainjclcod4f_56(s, ctx) ==
  LET r == MemberValuejclcod4f_55(s, ctx, Units1114) IN IF r.c.type = "nullish" THEN Ok(r.s, Undefined) ELSE r
Units1115 == StringUnits("child")
Declarejclcod4f_57(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units1115, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Chainjclcod4f_56(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_59(s, ctx, pos) ==
  LET r == Optionaljclcod4f_54(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units18), pos)
Units1116 == <<4588, 55407, 28, 25>>
Memberjclcod4f_60(s, ctx) ==
  LET r == MemberValuejclcod4f_59(s, ctx, Units1116) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Chainjclcod4f_61(s, ctx) ==
  LET r == Memberjclcod4f_60(s, ctx) IN IF r.c.type = "nullish" THEN Ok(r.s, Undefined) ELSE r
Units1117 == StringUnits("first")
Declarejclcod4f_62(s, ctx) ==
  LET l1 == Ok(s, LocalReference(6, TRUE, Units1117, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Chainjclcod4f_61(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Optionaljclcod4f_63(s, ctx) ==
  LET r == LocalValue(s, 5, Units1115) IN IF IsAbrupt(r) THEN r ELSE IF IsNullish(Val(r)) THEN Abrupt(r.s, Completion("nullish", Undefined, Empty)) ELSE r
MemberValuejclcod4f_64(s, ctx, pos) ==
  LET r == Optionaljclcod4f_63(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units18), pos)
Units1118 == <<4588, 55407, 29, 23>>
Memberjclcod4f_65(s, ctx) ==
  LET r == MemberValuejclcod4f_64(s, ctx, Units1118) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Chainjclcod4f_66(s, ctx) ==
  LET r == Memberjclcod4f_65(s, ctx) IN IF r.c.type = "nullish" THEN Ok(r.s, Undefined) ELSE r
Units1119 == StringUnits("last")
Declarejclcod4f_67(s, ctx) ==
  LET l1 == Ok(s, LocalReference(7, TRUE, Units1119, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Chainjclcod4f_66(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_68(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units354) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units4), pos)
Units1120 == <<4588, 55407, 31, 11>>
Binaryjclcod4f_69(s, ctx) ==
  LET r == MemberValuejclcod4f_68(s, ctx, Units1120) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_70(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units1113) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units585), pos)
Units1121 == <<4588, 55407, 32, 13>>
Unaryjclcod4f_71(s, ctx) ==
  UnaryThen("!", MemberValuejclcod4f_70(s, ctx, Units1121))
Logicaljclcod4f_72(s, ctx) ==
  LET r == Binaryjclcod4f_69(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Unaryjclcod4f_71(r.s, ctx)
MemberValuejclcod4f_73(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units1113) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units18), pos)
Units1122 == <<4588, 55407, 33, 12>>
MemberValuejclcod4f_74(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_73(s, ctx, Units1122) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units4), pos)
Units1123 == <<4588, 55407, 33, 18>>
Binaryjclcod4f_75(s, ctx) ==
  LET r == MemberValuejclcod4f_74(s, ctx, Units1123) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_76(s, ctx) ==
  LET r == Logicaljclcod4f_72(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_75(r.s, ctx)
Optionaljclcod4f_77(s, ctx) ==
  LET r == LocalValue(s, 6, Units1117) IN IF IsAbrupt(r) THEN r ELSE IF IsNullish(Val(r)) THEN Abrupt(r.s, Completion("nullish", Undefined, Empty)) ELSE r
MemberValuejclcod4f_78(s, ctx, pos) ==
  LET r == Optionaljclcod4f_77(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units27), pos)
Units1124 == <<4588, 55407, 34, 12>>
Chainjclcod4f_79(s, ctx) ==
  LET r == MemberValuejclcod4f_78(s, ctx, Units1124) IN IF r.c.type = "nullish" THEN Ok(r.s, Undefined) ELSE r
Binaryjclcod4f_80(s, ctx) ==
  LET r == Chainjclcod4f_79(s, ctx) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units616)))
Logicaljclcod4f_81(s, ctx) ==
  LET r == Logicaljclcod4f_76(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_80(r.s, ctx)
MemberValuejclcod4f_82(s, ctx, pos) ==
  LET r == LocalValue(s, 6, Units1117) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units132), pos)
Units1125 == <<4588, 55407, 35, 27>>
Calljclcod4f_84(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1125, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 128512, m |-> <<>>, e |-> 0])>>), Units1103)
Units1126 == <<4588, 55407, 35, 11>>
Binaryjclcod4f_85(s, ctx) ==
  LET r == MemberValuejclcod4f_82(s, ctx, Units1126) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", GetValueThen(Calljclcod4f_84(r.s, ctx)))
Logicaljclcod4f_86(s, ctx) ==
  LET r == Logicaljclcod4f_81(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_85(r.s, ctx)
Binaryjclcod4f_87(s, ctx) ==
  LET r == LocalValue(s, 5, Units1115) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "!==", IdentifierValue(r.s, ctx.lex, Units102, TRUE, <<>>))
Logicaljclcod4f_88(s, ctx) ==
  LET r == Logicaljclcod4f_86(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_87(r.s, ctx)
MemberValuejclcod4f_89(s, ctx, pos) ==
  LET r == LocalValue(s, 5, Units1115) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units585), pos)
Units1127 == <<4588, 55407, 37, 12>>
Unaryjclcod4f_90(s, ctx) ==
  UnaryThen("!", MemberValuejclcod4f_89(s, ctx, Units1127))
Logicaljclcod4f_91(s, ctx) ==
  LET r == Logicaljclcod4f_88(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Unaryjclcod4f_90(r.s, ctx)
MemberValuejclcod4f_92(s, ctx, pos) ==
  LET r == LocalValue(s, 5, Units1115) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units731), pos)
Units1128 == <<4588, 55407, 38, 12>>
Unaryjclcod4f_93(s, ctx) ==
  UnaryThen("!", MemberValuejclcod4f_92(s, ctx, Units1128))
Logicaljclcod4f_94(s, ctx) ==
  LET r == Logicaljclcod4f_91(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Unaryjclcod4f_93(r.s, ctx)
MemberValuejclcod4f_95(s, ctx, pos) ==
  LET r == LocalValue(s, 5, Units1115) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units18), pos)
Units1129 == <<4588, 55407, 39, 11>>
MemberValuejclcod4f_96(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_95(s, ctx, Units1129) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units4), pos)
Units1130 == <<4588, 55407, 39, 17>>
Binaryjclcod4f_97(s, ctx) ==
  LET r == MemberValuejclcod4f_96(s, ctx, Units1130) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_98(s, ctx) ==
  LET r == Logicaljclcod4f_94(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_97(r.s, ctx)
Optionaljclcod4f_99(s, ctx) ==
  LET r == LocalValue(s, 7, Units1119) IN IF IsAbrupt(r) THEN r ELSE IF IsNullish(Val(r)) THEN Abrupt(r.s, Completion("nullish", Undefined, Empty)) ELSE r
MemberValuejclcod4f_100(s, ctx, pos) ==
  LET r == Optionaljclcod4f_99(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units27), pos)
Units1131 == <<4588, 55407, 40, 11>>
Chainjclcod4f_101(s, ctx) ==
  LET r == MemberValuejclcod4f_100(s, ctx, Units1131) IN IF r.c.type = "nullish" THEN Ok(r.s, Undefined) ELSE r
Binaryjclcod4f_102(s, ctx) ==
  LET r == Chainjclcod4f_101(s, ctx) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units616)))
Logicaljclcod4f_103(s, ctx) ==
  LET r == Logicaljclcod4f_98(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_102(r.s, ctx)
MemberValuejclcod4f_104(s, ctx, pos) ==
  LET r == LocalValue(s, 7, Units1119) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units132), pos)
Units1132 == <<4588, 55407, 41, 10>>
Binaryjclcod4f_105(s, ctx) ==
  LET r == MemberValuejclcod4f_104(s, ctx, Units1132) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(<<120>>)))
Logicaljclcod4f_106(s, ctx) ==
  LET r == Logicaljclcod4f_103(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_105(r.s, ctx)
Units1133 == StringUnits("matches")
Declarejclcod4f_107(s, ctx) ==
  LET l1 == Ok(s, LocalReference(8, TRUE, Units1133, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Logicaljclcod4f_106(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1134 == <<4588, 55407, 42, 25>>
Calljclcod4f_109(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1083, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1134, Val(c), Undefined, Argumentsjclcod4f_48(c.s, ctx), Units1083)
Units1135 == StringUnits("wrong selector")
Conditionaljclcod4f_110(s, ctx) ==
  LET r == LocalValue(s, 8, Units1133) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_109(r.s, ctx)) ELSE Ok(r.s, Str(Units1135))
Assignjclcod4f_111(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1082, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_110(t.s, ctx))
Statementsjclcod4f_112(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_25(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_43(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_47(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_51(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_53(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Declarejclcod4f_57(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Declarejclcod4f_62(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Declarejclcod4f_67(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  LET q9 == StatementResult(Declarejclcod4f_107(q8.s, ctx), Val(q8)) IN IF IsAbrupt(q9) THEN q9 ELSE
  StatementResult(Assignjclcod4f_111(q9.s, ctx), Val(q9))
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_112(s, bodyCtx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 350, 1039>>, naming |-> [naming |-> "static", sfi |-> Units1086, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_113(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_114(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1086, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_113(l1.s, ctx, Str(Units1086))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_115(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1081, TRUE, <<>>))
Units1136 == StringUnits("1f600")
Binaryjclcod4f_116(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1082, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units1136)))
Logicaljclcod4f_117(s, ctx) ==
  LET r == Unaryjclcod4f_115(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_116(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1040, 1077>>, naming |-> [naming |-> "static", sfi |-> Units1087, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_118(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_119(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1087, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_118(l1.s, ctx, Str(Units1087))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_28(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_38(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Empty, Empty, Empty, Empty, Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_117(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 115, 116, 114, 97, 108, 69, 115, 99, 97, 112, 101>>, converted, {}, a, "checkAstralEscape throws: ", ", at model.ts:11")
checkAstralEscape == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 115, 116, 114, 97, 108, 76, 105, 116, 101, 114, 97, 108>>, converted, {}, a, "checkAstralLiteral throws: ", ", at model.ts:16")
checkAstralLiteral == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 69, 115, 99, 97, 112, 101, 100, 65, 110, 99, 101, 115, 116, 111, 114>>, converted, {}, a, "checkEscapedAncestor throws: ", ", at model.ts:21")
checkEscapedAncestor == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<101, 115, 99, 97, 112, 101, 115, 68, 101, 99, 111, 100, 101, 84, 111, 84, 104, 101, 105, 114, 67, 111, 100, 101, 80, 111, 105, 110, 116>>, converted.args)
escapesDecodeToTheirCodePoint == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkAstralEscape
        \/ checkAstralLiteral
        \/ checkEscapedAncestor
Spec == /\ Init
        /\ [][Next]_vars
====
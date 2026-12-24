---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 102
LoopBasejclcod4f == 2
Units663 == StringUnits("pattern")
Units15 == StringUnits("value")
Units279 == StringUnits("length")
Units868 == StringUnits("format")
Units19 == StringUnits("Date")
Units268 == StringUnits("toString")
Units957 == StringUnits("result")
Member2dhw8hax_19(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(<<85, 84, 67>>), TRUE, Empty))
Units141 == StringUnits("Date.UTC")
Units772 == StringUnits("index")
Units37 == StringUnits("locale")
Units424 == StringUnits("QQQQ")
Units425 == StringUnits("QQQQQ")
Units1274 == StringUnits("zhTW")
Units1276 == StringUnits("tested")
Units1277 == StringUnits("quarterNames")
Units1278 == StringUnits("expected")
Units1279 == StringUnits("toCodePoints")
Units1280 == StringUnits("readQuarters")
Units1281 == StringUnits("formatQuarters")
Units1282 == StringUnits("formatNarrowQuarters")
Units1283 == StringUnits("namesQuarters")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1276, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1277, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1278, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, FALSE, Units957, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Binaryjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 3, Units772) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Conditionaljclcod4f_7(s, ctx) ==
  LET r == Binaryjclcod4f_6(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(<<>>)) ELSE Ok(r.s, Str(<<32>>))
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units772) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1284 == StringUnits("charCodeAt")
Memberjclcod4f_9(s, ctx) ==
  LET r == LocalValue(s, 1, Units15) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1284), TRUE, Empty))
Units1285 == <<4588, 55407, 11, 48>>
Units1286 == StringUnits("value.charCodeAt")
Calljclcod4f_10(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1285, Val(c).f, Val(c).this, Argumentsjclcod4f_8(c.s, ctx), Units1286)
Memberjclcod4f_11(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units268), TRUE, Empty))
Units1287 == <<4588, 55407, 11, 66>>
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1287, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 16, m |-> <<>>, e |-> 0])>>))
Binaryjclcod4f_13(s, ctx) ==
  LET r == Conditionaljclcod4f_7(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_12(r.s, ctx)))
Assignjclcod4f_22(s, ctx) ==
  LET t == Ok(s, LocalReference(2, FALSE, Units957, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Binaryjclcod4f_13(old.s, ctx))
Statementsjclcod4f_23(s, ctx) ==
  StatementResult(Assignjclcod4f_22(s, ctx), Empty)
MemberValuejclcod4f_24(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units15) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units279), pos)
Units1288 == <<4588, 55407, 10, 37>>
Binaryjclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 3, Units772) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", MemberValuejclcod4f_24(r.s, ctx, Units1288))
Updatejclcod4f_26(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(3, FALSE, Units772, TRUE)))
Declarejclcod4f_27(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units772, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_28(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_27([s EXCEPT !.frame[3] = Empty], ctx)))
Statementsjclcod4f_29(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Forjclcod4f_28(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(LocalValue(q2.s, 2, Units957)), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_29(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 196>>, naming |-> [naming |-> "static", sfi |-> Units1279, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_30(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1279, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_30(l1.s, ctx, Str(Units1279))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1289 == StringUnits("labels")
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1278, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 2, Units1289))
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1276, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1290 == <<4588, 55407, 19, 38>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Member2dhw8hax_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1290, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2023, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 15, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0])>>), Units141)
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1291 == <<4588, 55407, 19, 24>>
Newjclcod4f_37(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1291, Val(r), Argumentsjclcod4f_36(r.s, ctx), Units19)
Objectjclcod4f_38(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units37), IdentifierValue(o.s, ctx.lex, Units1274, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_39(s, ctx) ==
  LET a1 == Newjclcod4f_37(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units663) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Objectjclcod4f_38(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units1292 == <<4588, 55407, 19, 17>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units868, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1292, Val(c), Undefined, Argumentsjclcod4f_39(c.s, ctx), Units868)
Units1293 == StringUnits("first")
Declarejclcod4f_41(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units1293, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_40(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1294 == <<4588, 55407, 20, 39>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Member2dhw8hax_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1294, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2023, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 9, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 15, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0])>>), Units141)
Argumentsjclcod4f_44(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_43(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1295 == <<4588, 55407, 20, 25>>
Newjclcod4f_45(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1295, Val(r), Argumentsjclcod4f_44(r.s, ctx), Units19)
Argumentsjclcod4f_47(s, ctx) ==
  LET a1 == Newjclcod4f_45(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units663) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Objectjclcod4f_38(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units1296 == <<4588, 55407, 20, 18>>
Calljclcod4f_48(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units868, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1296, Val(c), Undefined, Argumentsjclcod4f_47(c.s, ctx), Units868)
Units1297 == StringUnits("fourth")
Declarejclcod4f_49(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units1297, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_48(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_50(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units1293) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1298 == <<4588, 55407, 21, 18>>
Calljclcod4f_51(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1279, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1298, Val(c), Undefined, Argumentsjclcod4f_50(c.s, ctx), Units1279)
Binaryjclcod4f_52(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_51(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(<<32, 47, 32>>)))
Argumentsjclcod4f_53(s, ctx) ==
  LET a1 == LocalValue(s, 4, Units1297) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1299 == <<4588, 55407, 21, 48>>
Calljclcod4f_54(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1279, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1299, Val(c), Undefined, Argumentsjclcod4f_53(c.s, ctx), Units1279)
Binaryjclcod4f_55(s, ctx) ==
  LET r == Binaryjclcod4f_52(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_54(r.s, ctx)))
Assignjclcod4f_56(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1277, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_55(t.s, ctx))
Statementsjclcod4f_57(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_32(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_33(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_41(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_49(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_56(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_57(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 197, 520>>, naming |-> [naming |-> "static", sfi |-> Units1280, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_58(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_59(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1280, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_58(l1.s, ctx, Str(Units1280))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1300 == <<4588, 55407, 25, 3>>
Units1301 == StringUnits("7b2c 4e00 5b63 5ea6 / 7b2c 56db 5b63 5ea6")
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1280, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1300, Val(c), Undefined, Ok(c.s, <<Str(Units424), Str(Units1301)>>), Units1280)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 521, 593>>, naming |-> [naming |-> "static", sfi |-> Units1281, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_61(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_62(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1281, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_61(l1.s, ctx, Str(Units1281))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1302 == <<4588, 55407, 27, 43>>
Units1303 == StringUnits("31 / 34")
Calljclcod4f_63(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1280, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1302, Val(c), Undefined, Ok(c.s, <<Str(Units425), Str(Units1303)>>), Units1280)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 594, 631>>, naming |-> [naming |-> "static", sfi |-> Units1282, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_64(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_65(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1282, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_64(l1.s, ctx, Str(Units1282))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_66(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1276, TRUE, <<>>))
Binaryjclcod4f_67(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1277, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1278, TRUE, <<>>))
Logicaljclcod4f_68(s, ctx) ==
  LET r == Unaryjclcod4f_66(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_67(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 632, 673>>, naming |-> [naming |-> "static", sfi |-> Units1283, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_69(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_70(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1283, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_69(l1.s, ctx, Str(Units1283))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_60(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_63(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_68(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_25(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Statementsjclcod4f_23(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_26(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 111, 114, 109, 97, 116, 81, 117, 97, 114, 116, 101, 114, 115>>, converted, {}, a, "formatQuarters throws: ", ", at model.ts:24")
formatQuarters == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 111, 114, 109, 97, 116, 78, 97, 114, 114, 111, 119, 81, 117, 97, 114, 116, 101, 114, 115>>, converted, {}, a, "formatNarrowQuarters throws: ", ", at model.ts:27")
formatNarrowQuarters == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<110, 97, 109, 101, 115, 81, 117, 97, 114, 116, 101, 114, 115>>, converted.args)
namesQuarters == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ formatQuarters
        \/ formatNarrowQuarters
Spec == /\ Init
        /\ [][Next]_vars
====
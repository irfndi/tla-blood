---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 207
Units40 == StringUnits("Vector")
Units44 == StringUnits("Deque")
Units58 == StringUnits("equals")
Units77 == StringUnits("next")
Units96 == StringUnits("pointer")
Units134 == StringUnits("begin")
Units140 == StringUnits("rBegin")
Units173 == StringUnits("eraseElementByIterator")
Units204 == StringUnits("find")
Units206 == StringUnits("reverse")
Units496 == StringUnits("0")
Units1147 == StringUnits("1")
Units1236 == StringUnits("tested")
Units1237 == StringUnits("dequeTested")
Units1238 == StringUnits("keptPosition")
Units1239 == StringUnits("items")
Units1240 == StringUnits("didEraseInReverse")
Units1241 == StringUnits("eraseByIterator")
Units1242 == StringUnits("eraseFromDeque")
Units1243 == StringUnits("eraseInReverse")
Units1244 == StringUnits("returnsNextIterator")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1236, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1237, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1238, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1239, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units206, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1240, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_9(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1236, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_10(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units496), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units1147), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 20, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(<<50>>), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(<<51>>), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 40, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Arrayjclcod4f_10(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1245 == <<4588, 55407, 13, 18>>
Newjclcod4f_12(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units40, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1245, Val(r), Argumentsjclcod4f_11(r.s, ctx), Units40)
Units1246 == StringUnits("vector")
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1246, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_12(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_14(s, ctx) ==
  LET r == LocalValue(s, 1, Units1246) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units204), TRUE, Empty))
Units1247 == <<4588, 55407, 14, 47>>
Units1248 == StringUnits("vector.find")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1247, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 20, m |-> <<>>, e |-> 0])>>), Units1248)
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 1, Units1246) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units173), TRUE, Empty))
Units1249 == <<4588, 55407, 14, 17>>
Units1250 == StringUnits("vector.eraseElementByIterator")
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1249, Val(c).f, Val(c).this, Argumentsjclcod4f_16(c.s, ctx), Units1250)
MemberValuejclcod4f_19(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units96), pos)
Units1251 == <<4588, 55407, 14, 57>>
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_19(t.s, ctx, Units1251))
Statementsjclcod4f_21(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_9(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_13(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_20(q2.s, ctx), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_21(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 138>>, naming |-> [naming |-> "static", sfi |-> Units1241, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_22(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_23(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1241, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_22(l1.s, ctx, Str(Units1241))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1237, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1252 == <<4588, 55407, 19, 17>>
Newjclcod4f_27(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units44, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1252, Val(r), Argumentsjclcod4f_11(r.s, ctx), Units44)
Units1253 == StringUnits("deque")
Declarejclcod4f_28(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1253, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_27(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_29(s, ctx) ==
  LET r == LocalValue(s, 1, Units1253) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units204), TRUE, Empty))
Units1254 == <<4588, 55407, 20, 53>>
Units1255 == StringUnits("deque.find")
Calljclcod4f_30(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1254, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 20, m |-> <<>>, e |-> 0])>>), Units1255)
Argumentsjclcod4f_31(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_30(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_32(s, ctx) ==
  LET r == LocalValue(s, 1, Units1253) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units173), TRUE, Empty))
Units1256 == <<4588, 55407, 20, 24>>
Units1257 == StringUnits("deque.eraseElementByIterator")
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1256, Val(c).f, Val(c).this, Argumentsjclcod4f_31(c.s, ctx), Units1257)
Units1258 == StringUnits("result")
Declarejclcod4f_34(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units1258, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_33(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_35(s, ctx) ==
  LET r == LocalValue(s, 1, Units1253) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units134), TRUE, Empty))
Units1259 == <<4588, 55407, 21, 38>>
Units1260 == StringUnits("deque.begin")
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1259, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1260)
Memberjclcod4f_37(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_36(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units77), TRUE, Empty))
Units1261 == <<4588, 55407, 21, 46>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1261, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_39(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_38(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_40(s, ctx) ==
  LET r == LocalValue(s, 2, Units1258) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units58), TRUE, Empty))
Units1262 == <<4588, 55407, 21, 25>>
Units1263 == StringUnits("result.equals")
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_40(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1262, Val(c).f, Val(c).this, Argumentsjclcod4f_39(c.s, ctx), Units1263)
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1238, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_41(t.s, ctx)))
Arrayjclcod4f_43(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == LocalValue(a.s, 1, Units1253) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIteratorNamed(e1.s, Val(e1), Units1253) IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  Ok(e1p.s, Val(e1p)))
Units1264 == StringUnits("join")
Memberjclcod4f_44(s, ctx) ==
  LET r == Arrayjclcod4f_43(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1264), TRUE, Empty))
Units1265 == <<4588, 55407, 22, 22>>
Units1266 == StringUnits(",")
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1265, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1266)>>))
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1239, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_45(t.s, ctx)))
Statementsjclcod4f_47(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_24(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_28(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_34(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_42(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_46(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_47(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 139, 363>>, naming |-> [naming |-> "static", sfi |-> Units1242, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1242, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units1242))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_50(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1240, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1267 == <<4588, 55407, 27, 18>>
Newjclcod4f_53(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units40, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1267, Val(r), Argumentsjclcod4f_11(r.s, ctx), Units40)
Declarejclcod4f_54(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1246, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_53(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1268 == <<4588, 55407, 28, 17>>
Newjclcod4f_57(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units44, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1268, Val(r), Argumentsjclcod4f_11(r.s, ctx), Units44)
Declarejclcod4f_58(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units1253, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_57(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_59(s, ctx) ==
  LET r == LocalValue(s, 1, Units1246) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units140), TRUE, Empty))
Units1269 == <<4588, 55407, 29, 54>>
Units1270 == StringUnits("vector.rBegin")
Calljclcod4f_60(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_59(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1269, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1270)
Memberjclcod4f_61(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_60(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units77), TRUE, Empty))
Units1271 == <<4588, 55407, 29, 63>>
Calljclcod4f_62(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_61(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1271, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_63(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_62(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1272 == <<4588, 55407, 29, 24>>
Calljclcod4f_65(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1272, Val(c).f, Val(c).this, Argumentsjclcod4f_63(c.s, ctx), Units1250)
Units1273 == StringUnits("first")
Declarejclcod4f_66(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units1273, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_65(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_67(s, ctx) ==
  LET r == LocalValue(s, 2, Units1253) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units140), TRUE, Empty))
Units1274 == <<4588, 55407, 30, 53>>
Units1275 == StringUnits("deque.rBegin")
Calljclcod4f_68(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_67(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1274, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1275)
Memberjclcod4f_69(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_68(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units77), TRUE, Empty))
Units1276 == <<4588, 55407, 30, 62>>
Calljclcod4f_70(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_69(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1276, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_71(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_70(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_72(s, ctx) ==
  LET r == LocalValue(s, 2, Units1253) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units173), TRUE, Empty))
Units1277 == <<4588, 55407, 30, 24>>
Calljclcod4f_73(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_72(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1277, Val(c).f, Val(c).this, Argumentsjclcod4f_71(c.s, ctx), Units1257)
Units1278 == StringUnits("second")
Declarejclcod4f_74(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units1278, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_73(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_75(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units1273) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units96), pos)
Units1279 == <<4588, 55407, 31, 19>>
Binaryjclcod4f_76(s, ctx) ==
  LET r == MemberValuejclcod4f_75(s, ctx, Units1279) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units1266)))
MemberValuejclcod4f_77(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units1278) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units96), pos)
Units1280 == <<4588, 55407, 31, 42>>
Binaryjclcod4f_78(s, ctx) ==
  LET r == Binaryjclcod4f_76(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_77(r.s, ctx, Units1280))
Assignjclcod4f_79(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units206, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_78(t.s, ctx))
Statementsjclcod4f_80(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_50(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_54(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_58(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_66(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_74(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_79(q5.s, ctx), Val(q5))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_80(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 364, 683>>, naming |-> [naming |-> "static", sfi |-> Units1243, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_81(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_82(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1243, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_81(l1.s, ctx, Str(Units1243))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_83(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1236, TRUE, <<>>))
Binaryjclcod4f_84(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units77, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_85(s, ctx) ==
  LET r == Unaryjclcod4f_83(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_84(r.s, ctx)
Unaryjclcod4f_86(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1237, TRUE, <<>>))
Units1281 == StringUnits("10,30,40")
Binaryjclcod4f_87(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1239, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units1281)))
Logicaljclcod4f_88(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1238, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_87(r.s, ctx)
Logicaljclcod4f_89(s, ctx) ==
  LET r == Unaryjclcod4f_86(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_88(r.s, ctx)
Logicaljclcod4f_90(s, ctx) ==
  LET r == Logicaljclcod4f_85(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_89(r.s, ctx)
Unaryjclcod4f_91(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1240, TRUE, <<>>))
Units1282 == StringUnits("20,20")
Binaryjclcod4f_92(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units206, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units1282)))
Logicaljclcod4f_93(s, ctx) ==
  LET r == Unaryjclcod4f_91(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_92(r.s, ctx)
Logicaljclcod4f_94(s, ctx) ==
  LET r == Logicaljclcod4f_90(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_93(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 684, 826>>, naming |-> [naming |-> "static", sfi |-> Units1244, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_95(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_96(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1244, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_95(l1.s, ctx, Str(Units1244))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_94(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 114, 97, 115, 101, 66, 121, 73, 116, 101, 114, 97, 116, 111, 114>>, converted, {}, a, "eraseByIterator throws: ", ", at model.ts:11")
eraseByIterator == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 114, 97, 115, 101, 70, 114, 111, 109, 68, 101, 113, 117, 101>>, converted, {}, a, "eraseFromDeque throws: ", ", at model.ts:17")
eraseFromDeque == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 114, 97, 115, 101, 73, 110, 82, 101, 118, 101, 114, 115, 101>>, converted, {}, a, "eraseInReverse throws: ", ", at model.ts:25")
eraseInReverse == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 116, 117, 114, 110, 115, 78, 101, 120, 116, 73, 116, 101, 114, 97, 116, 111, 114>>, converted.args)
returnsNextIterator == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ eraseByIterator
        \/ eraseFromDeque
        \/ eraseInReverse
Spec == /\ Init
        /\ [][Next]_vars
====
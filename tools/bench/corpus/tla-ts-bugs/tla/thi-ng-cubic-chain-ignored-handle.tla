---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 254
Units118 == StringUnits("0")
Units120 == StringUnits("1")
Units321 == StringUnits("pathBuilder")
Units490 == StringUnits("points")
Units500 == StringUnits("geo")
Units526 == StringUnits("expected")
Units697 == StringUnits("segments")
Units772 == StringUnits("p")
Arraynve86xys_2288(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsnve86xys_2294(s, ctx) ==
  LET a1 == Arraynve86xys_2293(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1073 == StringUnits("current")
Units1114 == StringUnits("moveTo")
Units1138 == StringUnits("cubicTo")
Units1152 == StringUnits("cubicChainTo")
Units1220 == StringUnits("tested")
Units1221 == StringUnits("result")
Units1222 == StringUnits("chained")
Units1223 == StringUnits("explicit")
Units1224 == StringUnits("handleMatches")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1220, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1221, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units526, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_5(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Arrayjclcod4f_5(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrayjclcod4f_6(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_10(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Arraynve86xys_2288(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrayjclcod4f_9(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Arrayjclcod4f_10(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units1225 == <<4588, 55407, 8, 13>>
Calljclcod4f_14(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units321, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1225, Val(c), Undefined, Ok(c.s, <<>>), Units321)
Memberjclcod4f_15(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_14(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1114), TRUE, Empty))
Units1226 == <<4588, 55407, 8, 27>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1226, Val(c).f, Val(c).this, Argumentsnve86xys_2294(c.s, ctx))
Memberjclcod4f_17(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1138), TRUE, Empty))
Units1227 == <<4588, 55407, 8, 41>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1227, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx))
Memberjclcod4f_19(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1152), TRUE, Empty))
Units1228 == <<4588, 55407, 8, 68>>
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1228, Val(c).f, Val(c).this, Argumentsjclcod4f_7(c.s, ctx))
Memberjclcod4f_21(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_20(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1073), TRUE, Empty))
Units1229 == <<4588, 55407, 8, 94>>
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1229, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Declarejclcod4f_23(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units772, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_22(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1220, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_25(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units772) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units697), pos)
Units1230 == <<4588, 55407, 10, 14>>
Memberjclcod4f_26(s, ctx) ==
  LET r == MemberValuejclcod4f_25(s, ctx, Units1230) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_27(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units500), pos)
Units1231 == <<4588, 55407, 10, 26>>
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_27(s, ctx, Units1231) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units490), pos)
Units1232 == <<4588, 55407, 10, 30>>
Memberjclcod4f_29(s, ctx) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units1232) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units1233 == StringUnits("join")
Memberjclcod4f_30(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1233), TRUE, Empty))
Units1234 == <<4588, 55407, 10, 40>>
Units1235 == StringUnits(",")
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1234, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1235)>>))
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1221, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_31(t.s, ctx)))
Units1236 == StringUnits("6,3")
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units526, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1236)))
Statementsjclcod4f_34(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_23(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_24(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_32(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_33(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_34(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 200>>, naming |-> [naming |-> "static", sfi |-> Units1222, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_35(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1222, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_35(l1.s, ctx, Str(Units1222))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_37(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == Arrayjclcod4f_37(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrayjclcod4f_5(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Arrayjclcod4f_6(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units1237 == <<4588, 55407, 15, 13>>
Calljclcod4f_47(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units321, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1237, Val(c), Undefined, Ok(c.s, <<>>), Units321)
Memberjclcod4f_48(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_47(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1114), TRUE, Empty))
Units1238 == <<4588, 55407, 15, 27>>
Calljclcod4f_49(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_48(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1238, Val(c).f, Val(c).this, Argumentsnve86xys_2294(c.s, ctx))
Memberjclcod4f_50(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_49(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1138), TRUE, Empty))
Units1239 == <<4588, 55407, 15, 41>>
Calljclcod4f_51(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_50(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1239, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx))
Memberjclcod4f_52(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_51(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1138), TRUE, Empty))
Units1240 == <<4588, 55407, 15, 68>>
Calljclcod4f_53(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_52(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1240, Val(c).f, Val(c).this, Argumentsjclcod4f_40(c.s, ctx))
Memberjclcod4f_54(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_53(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1073), TRUE, Empty))
Units1241 == <<4588, 55407, 15, 95>>
Calljclcod4f_55(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_54(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1241, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Declarejclcod4f_56(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units772, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_55(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1242 == <<4588, 55407, 17, 14>>
Memberjclcod4f_59(s, ctx) ==
  LET r == MemberValuejclcod4f_25(s, ctx, Units1242) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_60(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_59(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units500), pos)
Units1243 == <<4588, 55407, 17, 26>>
MemberValuejclcod4f_61(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_60(s, ctx, Units1243) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units490), pos)
Units1244 == <<4588, 55407, 17, 30>>
Memberjclcod4f_62(s, ctx) ==
  LET r == MemberValuejclcod4f_61(s, ctx, Units1244) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Memberjclcod4f_63(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_62(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1233), TRUE, Empty))
Units1245 == <<4588, 55407, 17, 40>>
Calljclcod4f_64(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_63(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1245, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1235)>>))
Assignjclcod4f_65(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1221, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_64(t.s, ctx)))
Statementsjclcod4f_67(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_56(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_24(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_65(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_33(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_67(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 201, 401>>, naming |-> [naming |-> "static", sfi |-> Units1223, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_68(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_69(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1223, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_68(l1.s, ctx, Str(Units1223))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_70(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1220, TRUE, <<>>))
Binaryjclcod4f_71(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1221, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units526, TRUE, <<>>))
Logicaljclcod4f_72(s, ctx) ==
  LET r == Unaryjclcod4f_70(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_71(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 402, 437>>, naming |-> [naming |-> "static", sfi |-> Units1224, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_73(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_74(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1224, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_73(l1.s, ctx, Str(Units1224))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_72(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 97, 105, 110, 101, 100>>, converted, {})
chained == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 120, 112, 108, 105, 99, 105, 116>>, converted, {})
explicit == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<104, 97, 110, 100, 108, 101, 77, 97, 116, 99, 104, 101, 115>>, converted.args)
handleMatches == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ chained
        \/ explicit
Spec == /\ Init
        /\ [][Next]_vars
====
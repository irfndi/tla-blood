---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units23 == StringUnits("evaluate")
Units2 == StringUnits("result")
Units26 == StringUnits("Math")
Units12 == StringUnits("BezierInterpolant")
Units15 == StringUnits("inTangents")
Units20 == StringUnits("outTangents")
Units1 == StringUnits("tested")
Units3 == StringUnits("expected")
Units4 == StringUnits("fastStart")
Units5 == StringUnits("linearTime")
Units6 == StringUnits("markerAtPixel96")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units7 == StringUnits("0")
Units8 == StringUnits("1")
Arrayjclcod4f_5(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units7), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units8), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 55, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_6(s, ctx) ==
  LET a1 == Arrayjclcod4f_5(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units9 == StringUnits("Float64Array")
Units10 == <<4588, 55407, 8, 39>>
Newjclcod4f_7(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units10, Val(r), Argumentsjclcod4f_6(r.s, ctx), Units9)
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units7), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units8), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1536, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units11 == <<4588, 55407, 8, 66>>
Newjclcod4f_10(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units11, Val(r), Argumentsjclcod4f_9(r.s, ctx), Units9)
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Newjclcod4f_7(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Newjclcod4f_10(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>)
Units13 == <<4588, 55407, 8, 17>>
Newjclcod4f_12(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units12, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units13, Val(r), Argumentsjclcod4f_11(r.s, ctx), Units12)
Units14 == StringUnits("track")
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units14, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_12(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_14(s, ctx) ==
  LET r == LocalValue(s, 1, Units14) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units15), TRUE, Empty))
Units16 == StringUnits("2")
Units17 == <<30147, 14417, 2621, 174>>
Units18 == StringUnits("3")
Arrayjclcod4f_15(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units7), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units8), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units16), Ok(e2.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units17, e |-> -55]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units18), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 1024, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == Arrayjclcod4f_15(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units19 == <<4588, 55407, 9, 22>>
Newjclcod4f_17(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units19, Val(r), Argumentsjclcod4f_16(r.s, ctx), Units9)
Assignjclcod4f_18(s, ctx) ==
  LET t == Memberjclcod4f_14(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Newjclcod4f_17(t.s, ctx))
Memberjclcod4f_19(s, ctx) ==
  LET r == LocalValue(s, 1, Units14) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units20), TRUE, Empty))
Units21 == <<27263, 27000, 25165, 32>>
Arrayjclcod4f_20(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units7), Ok(a.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units21, e |-> -59]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units8), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 512, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units16), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 55, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units18), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 1536, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == Arrayjclcod4f_20(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units22 == <<4588, 55407, 10, 23>>
Newjclcod4f_22(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units22, Val(r), Argumentsjclcod4f_21(r.s, ctx), Units9)
Assignjclcod4f_23(s, ctx) ==
  LET t == Memberjclcod4f_19(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Newjclcod4f_22(t.s, ctx))
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Binaryjclcod4f_25(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 64, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == Binaryjclcod4f_25(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_27(s, ctx) ==
  LET r == LocalValue(s, 1, Units14) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units23), TRUE, Empty))
Units24 == <<4588, 55407, 12, 36>>
Units25 == StringUnits("track.evaluate")
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units24, Val(c).f, Val(c).this, Argumentsjclcod4f_26(c.s, ctx), Units25)
Memberjclcod4f_29(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units27 == StringUnits("round")
Memberjclcod4f_31(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units26, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units27), TRUE, Empty))
Units28 == <<4588, 55407, 12, 24>>
Units29 == StringUnits("Math.round")
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28, Val(c).f, Val(c).this, Argumentsjclcod4f_30(c.s, ctx), Units29)
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_32(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units30 == StringUnits("String")
Units31 == <<4588, 55407, 12, 12>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units30, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units31, Val(c), Undefined, Argumentsjclcod4f_33(c.s, ctx), Units30)
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_34(t.s, ctx)))
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<57, 54>>)))
Statementsjclcod4f_37(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_13(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_18(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_23(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_24(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_35(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_36(q5.s, ctx), Val(q5))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_37(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 324>>, naming |-> [naming |-> "static", sfi |-> Units4, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units4))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units32 == <<1>>
Arrayjclcod4f_40(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units7), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units8), Ok(e1.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units32, e |-> -2]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_41(s, ctx) ==
  LET a1 == Arrayjclcod4f_40(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units33 == <<4588, 55407, 17, 39>>
Newjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units33, Val(r), Argumentsjclcod4f_41(r.s, ctx), Units9)
Units34 == <<4588, 55407, 17, 68>>
Newjclcod4f_45(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units34, Val(r), Argumentsjclcod4f_9(r.s, ctx), Units9)
Argumentsjclcod4f_46(s, ctx) ==
  LET a1 == Newjclcod4f_42(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Newjclcod4f_45(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>)
Units35 == <<4588, 55407, 17, 17>>
Newjclcod4f_47(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units12, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units35, Val(r), Argumentsjclcod4f_46(r.s, ctx), Units12)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units14, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_47(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_50(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_51(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units7), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units8), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units16), Binaryjclcod4f_50(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units18), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 1024, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_52(s, ctx) ==
  LET a1 == Arrayjclcod4f_51(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units36 == <<4588, 55407, 18, 22>>
Newjclcod4f_53(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units36, Val(r), Argumentsjclcod4f_52(r.s, ctx), Units9)
Assignjclcod4f_54(s, ctx) ==
  LET t == Memberjclcod4f_14(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Newjclcod4f_53(t.s, ctx))
Binaryjclcod4f_56(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_57(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units7), Binaryjclcod4f_56(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units8), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 512, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units16), Ok(e2.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units32, e |-> -2]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units18), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 1536, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_58(s, ctx) ==
  LET a1 == Arrayjclcod4f_57(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units37 == <<4588, 55407, 19, 23>>
Newjclcod4f_59(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units37, Val(r), Argumentsjclcod4f_58(r.s, ctx), Units9)
Assignjclcod4f_60(s, ctx) ==
  LET t == Memberjclcod4f_19(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Newjclcod4f_59(t.s, ctx))
Units38 == <<4588, 55407, 21, 36>>
Calljclcod4f_65(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units38, Val(c).f, Val(c).this, Argumentsjclcod4f_26(c.s, ctx), Units25)
Memberjclcod4f_66(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_65(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_67(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_66(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units39 == <<4588, 55407, 21, 24>>
Calljclcod4f_69(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units39, Val(c).f, Val(c).this, Argumentsjclcod4f_67(c.s, ctx), Units29)
Argumentsjclcod4f_70(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_69(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units40 == <<4588, 55407, 21, 12>>
Calljclcod4f_71(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units30, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units40, Val(c), Undefined, Argumentsjclcod4f_70(c.s, ctx), Units30)
Assignjclcod4f_72(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_71(t.s, ctx)))
Statementsjclcod4f_74(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_48(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_54(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_60(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_24(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_72(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_36(q5.s, ctx), Val(q5))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_74(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 325, 654>>, naming |-> [naming |-> "static", sfi |-> Units5, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_75(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_76(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_75(l1.s, ctx, Str(Units5))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_77(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>))
Binaryjclcod4f_78(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3, TRUE, <<>>))
Logicaljclcod4f_79(s, ctx) ==
  LET r == Unaryjclcod4f_77(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_78(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 655, 690>>, naming |-> [naming |-> "static", sfi |-> Units6, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_80(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_81(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_80(l1.s, ctx, Str(Units6))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_79(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 97, 115, 116, 83, 116, 97, 114, 116>>, converted, {})
fastStart == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 105, 110, 101, 97, 114, 84, 105, 109, 101>>, converted, {})
linearTime == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 97, 114, 107, 101, 114, 65, 116, 80, 105, 120, 101, 108, 57, 54>>, converted.args)
markerAtPixel96 == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ fastStart
        \/ linearTime
Spec == /\ Init
        /\ [][Next]_vars
====
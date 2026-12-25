---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
LoopBasejclcod4f == 0
Units43 == StringUnits("length")
Units25 == StringUnits("0")
Units26 == StringUnits("1")
Units38 == StringUnits("write")
Units29 == StringUnits("from")
Units21 == StringUnits("alloc")
Units32 == StringUnits("copy")
Units68 == StringUnits("data")
Units41 == StringUnits("ascii")
Units60 == StringUnits("concat")
Units54 == StringUnits("writeUInt16LE")
Units45 == StringUnits("writeUInt32LE")
Units51 == StringUnits("writeInt32LE")
Units40 == StringUnits("BM")
Units34 == StringUnits("headerSize")
Units27 == StringUnits("2")
Units65 == StringUnits("decode")
Units1 == StringUnits("tested")
Units2 == StringUnits("headerBytes")
Units3 == StringUnits("pixels")
Units4 == StringUnits("buildBmp")
Units5 == StringUnits("decodeWithHeader")
Units6 == StringUnits("decodeBitmap")
Units7 == StringUnits("decodeShortHeader")
Units8 == StringUnits("reportsPixels")
MemberValuejclcod4f_2(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units10), pos)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units20 == <<4588, 55407, 11, 23>>
Memberjclcod4f_11(s, ctx) ==
  LET r == MemberValuejclcod4f_2(s, ctx, Units20) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units21), TRUE, Empty))
Units22 == <<4588, 55407, 11, 30>>
Units23 == StringUnits("buffer.Buffer.alloc")
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units22, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0])>>), Units23)
Units24 == StringUnits("body")
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units24, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_12(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units24) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Arrayjclcod4f_15(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units25), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 255, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units26), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units27), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(<<51>>), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(<<52>>), Ok(e4.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(<<53>>), Ok(e5.s, Num([k |-> "int", neg |-> FALSE, i |-> 255, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e6) THEN e6 ELSE
  Ok(e6.s, 6))
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == Arrayjclcod4f_15(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units28 == <<4588, 55407, 12, 10>>
Memberjclcod4f_18(s, ctx) ==
  LET r == MemberValuejclcod4f_2(s, ctx, Units28) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units29), TRUE, Empty))
Units30 == <<4588, 55407, 12, 17>>
Units31 == StringUnits("buffer.Buffer.from")
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units30, Val(c).f, Val(c).this, Argumentsjclcod4f_16(c.s, ctx), Units31)
Memberjclcod4f_20(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_19(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units32), TRUE, Empty))
Units33 == <<4588, 55407, 12, 60>>
Calljclcod4f_21(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_20(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units33, Val(c).f, Val(c).this, Argumentsjclcod4f_14(c.s, ctx))
Binaryjclcod4f_22(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 14, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 1, Units34))
Argumentsjclcod4f_23(s, ctx) ==
  LET a1 == Binaryjclcod4f_22(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units35 == <<4588, 55407, 13, 25>>
Memberjclcod4f_25(s, ctx) ==
  LET r == MemberValuejclcod4f_2(s, ctx, Units35) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units21), TRUE, Empty))
Units36 == <<4588, 55407, 13, 32>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units36, Val(c).f, Val(c).this, Argumentsjclcod4f_23(c.s, ctx), Units23)
Units37 == StringUnits("header")
Declarejclcod4f_27(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units37, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_26(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_28(s, ctx) ==
  LET r == LocalValue(s, 3, Units37) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units38), TRUE, Empty))
Units39 == <<4588, 55407, 14, 10>>
Units42 == StringUnits("header.write")
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units39, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units40), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Str(Units41)>>), Units42)
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units24) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units43), pos)
Units44 == <<4588, 55407, 15, 47>>
Binaryjclcod4f_32(s, ctx) ==
  LET r == Binaryjclcod4f_22(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_31(r.s, ctx, Units44))
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == Binaryjclcod4f_32(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>)
Memberjclcod4f_34(s, ctx) ==
  LET r == LocalValue(s, 3, Units37) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units45), TRUE, Empty))
Units46 == <<4588, 55407, 15, 10>>
Units47 == StringUnits("header.writeUInt32LE")
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units46, Val(c).f, Val(c).this, Argumentsjclcod4f_33(c.s, ctx), Units47)
Argumentsjclcod4f_37(s, ctx) ==
  LET a1 == Binaryjclcod4f_22(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0])>>)
Units48 == <<4588, 55407, 16, 10>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units48, Val(c).f, Val(c).this, Argumentsjclcod4f_37(c.s, ctx), Units47)
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units34) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 14, m |-> <<>>, e |-> 0])>>)
Units49 == <<4588, 55407, 17, 10>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units49, Val(c).f, Val(c).this, Argumentsjclcod4f_40(c.s, ctx), Units47)
Units50 == <<4588, 55407, 18, 10>>
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units50, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 18, m |-> <<>>, e |-> 0])>>), Units47)
Memberjclcod4f_45(s, ctx) ==
  LET r == LocalValue(s, 3, Units37) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units51), TRUE, Empty))
Units52 == <<4588, 55407, 19, 10>>
Units53 == StringUnits("header.writeInt32LE")
Calljclcod4f_46(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_45(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units52, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 22, m |-> <<>>, e |-> 0])>>), Units53)
Memberjclcod4f_47(s, ctx) ==
  LET r == LocalValue(s, 3, Units37) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units54), TRUE, Empty))
Units55 == <<4588, 55407, 20, 10>>
Units56 == StringUnits("header.writeUInt16LE")
Calljclcod4f_48(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_47(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units55, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 26, m |-> <<>>, e |-> 0])>>), Units56)
Units57 == <<4588, 55407, 21, 10>>
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_47(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units57, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 24, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 28, m |-> <<>>, e |-> 0])>>), Units56)
Units58 == <<4588, 55407, 22, 10>>
Calljclcod4f_52(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units58, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 46, m |-> <<>>, e |-> 0])>>), Units47)
Arrayjclcod4f_53(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units25), LocalValue(a.s, 3, Units37)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units26), LocalValue(e1.s, 2, Units24)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_54(s, ctx) ==
  LET a1 == Arrayjclcod4f_53(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units59 == <<4588, 55407, 23, 17>>
Memberjclcod4f_56(s, ctx) ==
  LET r == MemberValuejclcod4f_2(s, ctx, Units59) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units60), TRUE, Empty))
Units61 == <<4588, 55407, 23, 24>>
Units62 == StringUnits("buffer.Buffer.concat")
Calljclcod4f_57(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_56(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units61, Val(c).f, Val(c).this, Argumentsjclcod4f_54(c.s, ctx), Units62)
Statementsjclcod4f_58(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_13(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_21(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_27(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_29(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_35(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(GetValueThen(Calljclcod4f_39(q5.s, ctx)), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(GetValueThen(Calljclcod4f_42(q6.s, ctx)), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(GetValueThen(Calljclcod4f_44(q7.s, ctx)), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  LET q9 == StatementResult(GetValueThen(Calljclcod4f_46(q8.s, ctx)), Val(q8)) IN IF IsAbrupt(q9) THEN q9 ELSE
  LET q10 == StatementResult(GetValueThen(Calljclcod4f_48(q9.s, ctx)), Val(q9)) IN IF IsAbrupt(q10) THEN q10 ELSE
  LET q11 == StatementResult(GetValueThen(Calljclcod4f_50(q10.s, ctx)), Val(q10)) IN IF IsAbrupt(q11) THEN q11 ELSE
  LET q12 == StatementResult(GetValueThen(Calljclcod4f_52(q11.s, ctx)), Val(q11)) IN IF IsAbrupt(q12) THEN q12 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_57(q12.s, ctx))), Val(q12))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_58(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 574>>, naming |-> [naming |-> "static", sfi |-> Units4, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_59(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_60(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_59(l1.s, ctx, Str(Units4))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_61(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units34) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units63 == <<4588, 55407, 27, 30>>
Calljclcod4f_62(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units63, Val(c), Undefined, Argumentsjclcod4f_61(c.s, ctx), Units4)
Argumentsjclcod4f_63(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_62(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units64 == StringUnits("bmp")
Memberjclcod4f_64(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units64, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units65), TRUE, Empty))
Units66 == <<4588, 55407, 27, 23>>
Units67 == StringUnits("bmp.decode")
Calljclcod4f_65(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_64(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units66, Val(c).f, Val(c).this, Argumentsjclcod4f_63(c.s, ctx), Units67)
MemberValuejclcod4f_66(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_65(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units68), pos)
Units69 == StringUnits("decoded")
Units70 == <<4588, 55407, 27, 52>>
Declarejclcod4f_67(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units69, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_66(l1.s, ctx, Units70)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units71 == StringUnits("text")
Declarejclcod4f_68(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, FALSE, Units71, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
LoopIdjclcod4f_1 == LoopBasejclcod4f + 1
Units72 == StringUnits("index")
Binaryjclcod4f_69(s, ctx) ==
  LET r == LocalValue(s, 4, Units72) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Units73 == StringUnits(",")
Conditionaljclcod4f_70(s, ctx) ==
  LET r == Binaryjclcod4f_69(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(<<>>)) ELSE Ok(r.s, Str(Units73))
Memberjclcod4f_71(s, ctx) ==
  LET r == LocalValue(s, 2, Units69) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, LocalValue(r.s, 4, Units72))
Binaryjclcod4f_72(s, ctx) ==
  LET r == Conditionaljclcod4f_70(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Memberjclcod4f_71(r.s, ctx)))
Assignjclcod4f_77(s, ctx) ==
  LET t == Ok(s, LocalReference(3, FALSE, Units71, TRUE)) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Binaryjclcod4f_72(old.s, ctx))
Binaryjclcod4f_78(s, ctx) ==
  LET r == LocalValue(s, 4, Units72) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0])))
Updatejclcod4f_79(s, ctx) ==
  UpdateValueThen(TRUE, TRUE, Ok(s, LocalReference(4, FALSE, Units72, TRUE)))
Declarejclcod4f_80(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, FALSE, Units72, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Forjclcod4f_81(s, ctx) ==
  BreakTargetThen(ForDeclarationThen(ctx, [id |-> LoopIdjclcod4f_1, labels |-> {}, lets |-> <<>>], Declarejclcod4f_80([s EXCEPT !.frame[4] = Empty], ctx)))
Assignjclcod4f_82(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Assignjclcod4f_83(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units34))
Assignjclcod4f_84(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 3, Units71))
Statementsjclcod4f_85(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_67(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_68(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Forjclcod4f_81(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_82(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_83(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_84(q5.s, ctx), Val(q5))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_85(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 575, 830>>, naming |-> [naming |-> "static", sfi |-> Units5, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_86(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_87(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_86(l1.s, ctx, Str(Units5))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units74 == <<4588, 55407, 35, 35>>
Calljclcod4f_88(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units74, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 124, m |-> <<>>, e |-> 0])>>), Units5)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 831, 857>>, naming |-> [naming |-> "static", sfi |-> Units6, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_89(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_90(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_89(l1.s, ctx, Str(Units6))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units75 == <<4588, 55407, 37, 40>>
Calljclcod4f_91(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units75, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 40, m |-> <<>>, e |-> 0])>>), Units5)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 858, 883>>, naming |-> [naming |-> "static", sfi |-> Units7, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_92(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_93(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_92(l1.s, ctx, Str(Units7))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_94(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>))
Units76 == StringUnits("0,255,0,0,0,0,0,255")
Binaryjclcod4f_95(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units76)))
Logicaljclcod4f_96(s, ctx) ==
  LET r == Unaryjclcod4f_94(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_95(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 884, 932>>, naming |-> [naming |-> "static", sfi |-> Units8, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_97(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_98(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_97(l1.s, ctx, Str(Units8))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_88(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_91(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_96(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Loopjclcod4f_1(s, ctx, loop, v) ==
  LET r == Binaryjclcod4f_78(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN Ok(r.s, v) ELSE LET b == Assignjclcod4f_77(r.s, ctx) IN IF IterationEnd(b, loop.labels, v) # Empty THEN IterationEnd(b, loop.labels, v) ELSE LET p == CreatePerIterationEnvironment(b.s, ctx, loop.lets) IN IF IsAbrupt(p) THEN p ELSE ForIncrementThen(Val(p), loop, NextIterationValue(b.c, v), Updatejclcod4f_79(p.s, Val(p)))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 101, 99, 111, 100, 101, 66, 105, 116, 109, 97, 112>>, converted, {})
decodeBitmap == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 101, 99, 111, 100, 101, 83, 104, 111, 114, 116, 72, 101, 97, 100, 101, 114>>, converted, {})
decodeShortHeader == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 112, 111, 114, 116, 115, 80, 105, 120, 101, 108, 115>>, converted.args)
reportsPixels == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ decodeBitmap
        \/ decodeShortHeader
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 4
Units10 == StringUnits("param")
Units13 == StringUnits("y")
Units24 == StringUnits("x")
Units33 == StringUnits("tested")
Units34 == StringUnits("result")
Units35 == StringUnits("expected")
Units36 == StringUnits("shifted")
Units37 == StringUnits("aligned")
Units38 == StringUnits("rotationMatchesSelection")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units33, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units34, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units35, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units33, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units39 == StringUnits("0")
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units39), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units40 == StringUnits("Float64Array")
Units41 == <<4588, 55407, 9, 13>>
Newjclcod4f_8(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units40, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units41, Val(r), Argumentsjclcod4f_7(r.s, ctx), Units40)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units24, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_8(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units42 == StringUnits("1")
Arrayjclcod4f_10(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units39), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units42), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Arrayjclcod4f_10(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units43 == <<4588, 55407, 10, 13>>
Newjclcod4f_12(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units40, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units43, Val(r), Argumentsjclcod4f_11(r.s, ctx), Units40)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units13, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_12(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_14(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_15(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units39), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units42), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(<<50>>), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(<<51>>), Unaryjclcod4f_14(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(<<52>>), Ok(e4.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e5) THEN e5 ELSE
  Ok(e5.s, 5))
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == Arrayjclcod4f_15(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units44 == <<4588, 55407, 11, 17>>
Newjclcod4f_17(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units40, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units44, Val(r), Argumentsjclcod4f_16(r.s, ctx), Units40)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units10, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_17(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_19(s, ctx) ==
  LET a2 == LocalValue(s, 1, Units24) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a5 == LocalValue(a2.s, 2, Units13) IN IF IsAbrupt(a5) THEN a5 ELSE
  LET a8 == LocalValue(a5.s, 3, Units10) IN IF IsAbrupt(a8) THEN a8 ELSE
  Ok(a8.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a5), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a8)>>)
Units45 == StringUnits("fn")
Units46 == <<4588, 55407, 12, 3>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units45, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units46, Val(c), Undefined, Argumentsjclcod4f_19(c.s, ctx), Units45)
Memberjclcod4f_21(s, ctx) ==
  LET r == LocalValue(s, 1, Units24) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units47 == StringUnits("String")
Units48 == <<4588, 55407, 13, 12>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units47, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units48, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units47)
Units49 == StringUnits(",")
Binaryjclcod4f_24(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_23(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units49)))
Memberjclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 2, Units13) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units50 == <<4588, 55407, 13, 33>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units47, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units50, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units47)
Binaryjclcod4f_28(s, ctx) ==
  LET r == Binaryjclcod4f_24(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_27(r.s, ctx)))
Binaryjclcod4f_29(s, ctx) ==
  LET r == Binaryjclcod4f_28(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units49)))
Memberjclcod4f_30(s, ctx) ==
  LET r == LocalValue(s, 2, Units13) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_31(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units51 == <<4588, 55407, 13, 54>>
Calljclcod4f_32(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units47, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units51, Val(c), Undefined, Argumentsjclcod4f_31(c.s, ctx), Units47)
Binaryjclcod4f_33(s, ctx) ==
  LET r == Binaryjclcod4f_29(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_32(r.s, ctx)))
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units34, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_33(t.s, ctx))
Units52 == StringUnits("-20,6,9")
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units35, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units52)))
Statementsjclcod4f_36(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_13(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_18(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_20(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_34(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_35(q6.s, ctx), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_36(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 276>>, naming |-> [naming |-> "static", sfi |-> Units36, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_37(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_38(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units36, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_37(l1.s, ctx, Str(Units36))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units53 == <<4588, 55407, 19, 13>>
Newjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units40, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units53, Val(r), Argumentsjclcod4f_7(r.s, ctx), Units40)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units24, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_42(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units54 == <<4588, 55407, 20, 13>>
Newjclcod4f_46(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units40, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units54, Val(r), Argumentsjclcod4f_11(r.s, ctx), Units40)
Declarejclcod4f_47(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units13, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_46(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units55 == <<4588, 55407, 21, 17>>
Newjclcod4f_51(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units40, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units55, Val(r), Argumentsjclcod4f_16(r.s, ctx), Units40)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units10, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_51(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_53(s, ctx) ==
  LET a2 == LocalValue(s, 1, Units24) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a5 == LocalValue(a2.s, 2, Units13) IN IF IsAbrupt(a5) THEN a5 ELSE
  LET a8 == LocalValue(a5.s, 3, Units10) IN IF IsAbrupt(a8) THEN a8 ELSE
  Ok(a8.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a5), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a8)>>)
Units56 == <<4588, 55407, 22, 3>>
Calljclcod4f_54(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units45, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units56, Val(c), Undefined, Argumentsjclcod4f_53(c.s, ctx), Units45)
Units57 == <<4588, 55407, 23, 12>>
Calljclcod4f_57(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units47, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units57, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units47)
Binaryjclcod4f_58(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_57(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units49)))
Units58 == <<4588, 55407, 23, 33>>
Calljclcod4f_61(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units47, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units58, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units47)
Binaryjclcod4f_62(s, ctx) ==
  LET r == Binaryjclcod4f_58(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_61(r.s, ctx)))
Binaryjclcod4f_63(s, ctx) ==
  LET r == Binaryjclcod4f_62(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units49)))
Units59 == <<4588, 55407, 23, 54>>
Calljclcod4f_66(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units47, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units59, Val(c), Undefined, Argumentsjclcod4f_31(c.s, ctx), Units47)
Binaryjclcod4f_67(s, ctx) ==
  LET r == Binaryjclcod4f_63(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_66(r.s, ctx)))
Assignjclcod4f_68(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units34, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_67(t.s, ctx))
Units60 == StringUnits("-17,8,7")
Assignjclcod4f_69(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units35, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units60)))
Statementsjclcod4f_70(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_43(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_47(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_52(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_54(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_68(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_69(q6.s, ctx), Val(q6))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_70(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 277, 552>>, naming |-> [naming |-> "static", sfi |-> Units37, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_71(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_72(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units37, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_71(l1.s, ctx, Str(Units37))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_73(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units33, TRUE, <<>>))
Binaryjclcod4f_74(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units34, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units35, TRUE, <<>>))
Logicaljclcod4f_75(s, ctx) ==
  LET r == Unaryjclcod4f_73(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_74(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 553, 588>>, naming |-> [naming |-> "static", sfi |-> Units38, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_76(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_77(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units38, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_76(l1.s, ctx, Str(Units38))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_75(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 104, 105, 102, 116, 101, 100>>, converted, {})
shifted == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 108, 105, 103, 110, 101, 100>>, converted, {})
aligned == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 111, 116, 97, 116, 105, 111, 110, 77, 97, 116, 99, 104, 101, 115, 83, 101, 108, 101, 99, 116, 105, 111, 110>>, converted.args)
rotationMatchesSelection == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ shifted
        \/ aligned
Spec == /\ Init
        /\ [][Next]_vars
====
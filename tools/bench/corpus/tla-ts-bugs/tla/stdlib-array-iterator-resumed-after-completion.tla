---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 552
Units272 == StringUnits("x")
Units279 == StringUnits("value")
Units287 == StringUnits("0")
Units363 == StringUnits("String")
Units608 == StringUnits("push")
Units1695 == StringUnits("it")
Units1696 == StringUnits("next")
Units1698 == StringUnits("it.next")
Units1699 == StringUnits("done")
Units2050 == StringUnits("return")
Units2214 == StringUnits(",")
Units2508 == StringUnits("values")
Units3923 == StringUnits("array2iterator")
Units3958 == StringUnits("tested")
Units3959 == StringUnits("result")
Units3960 == StringUnits("expected")
Units3961 == StringUnits("appendAfterEnd")
Units3962 == StringUnits("appendAfterClose")
Units3963 == StringUnits("staysFinished")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3958, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3959, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3960, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_5(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units287), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units2508, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_5(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 1, Units272) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0])))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_7(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 67, 77>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_8(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units2508) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrowjclcod4f_8(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units3964 == <<4588, 55407, 9, 14>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3923, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3964, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units3923)
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units1695, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_10(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 2, Units1695) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1696), TRUE, Empty))
Units3965 == <<4588, 55407, 10, 20>>
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3965, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1698)
Units3966 == StringUnits("first")
Declarejclcod4f_14(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units3966, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_13(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3967 == <<4588, 55407, 11, 19>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3967, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1698)
Units3968 == StringUnits("last")
Declarejclcod4f_17(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units3968, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_16(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 1, Units2508) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units608), TRUE, Empty))
Units3969 == <<4588, 55407, 12, 10>>
Units3970 == StringUnits("values.push")
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3969, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>), Units3970)
Units3971 == <<4588, 55407, 13, 20>>
Calljclcod4f_21(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3971, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1698)
Units3972 == StringUnits("retry")
Declarejclcod4f_22(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units3972, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_21(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3958, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_24(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units3966) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units279), pos)
Units3973 == <<4588, 55407, 15, 25>>
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == MemberValuejclcod4f_24(s, ctx, Units3973) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3974 == <<4588, 55407, 15, 12>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units363, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3974, Val(c), Undefined, Argumentsjclcod4f_25(c.s, ctx), Units363)
Binaryjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units2214)))
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units3968) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1699), pos)
Units3975 == <<4588, 55407, 15, 52>>
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == MemberValuejclcod4f_28(s, ctx, Units3975) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3976 == <<4588, 55407, 15, 40>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units363, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3976, Val(c), Undefined, Argumentsjclcod4f_29(c.s, ctx), Units363)
Binaryjclcod4f_31(s, ctx) ==
  LET r == Binaryjclcod4f_27(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_30(r.s, ctx)))
Binaryjclcod4f_32(s, ctx) ==
  LET r == Binaryjclcod4f_31(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units2214)))
MemberValuejclcod4f_33(s, ctx, pos) ==
  LET r == LocalValue(s, 5, Units3972) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1699), pos)
MemberValuejclcod4f_34(s, ctx, pos) ==
  LET r == LocalValue(s, 5, Units3972) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units279), pos)
Units3977 == <<4588, 55407, 15, 102>>
Argumentsjclcod4f_35(s, ctx) ==
  LET a1 == MemberValuejclcod4f_34(s, ctx, Units3977) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3978 == <<4588, 55407, 15, 89>>
Calljclcod4f_36(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units363, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3978, Val(c), Undefined, Argumentsjclcod4f_35(c.s, ctx), Units363)
Units3979 == <<4588, 55407, 15, 73>>
Conditionaljclcod4f_37(s, ctx) ==
  LET r == MemberValuejclcod4f_33(s, ctx, Units3979) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units1699)) ELSE GetValueThen(Calljclcod4f_36(r.s, ctx))
Binaryjclcod4f_38(s, ctx) ==
  LET r == Binaryjclcod4f_32(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Conditionaljclcod4f_37(r.s, ctx))
Assignjclcod4f_39(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3959, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_38(t.s, ctx))
Units3980 == StringUnits("10,true,done")
Assignjclcod4f_40(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3960, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units3980)))
Statementsjclcod4f_41(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_14(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_17(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_19(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Declarejclcod4f_22(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_23(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Assignjclcod4f_39(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  StatementResult(Assignjclcod4f_40(q8.s, ctx), Val(q8))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_41(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 338>>, naming |-> [naming |-> "static", sfi |-> Units3961, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3961, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units3961))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 405, 415>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_48(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units2508) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrowjclcod4f_47(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units3981 == <<4588, 55407, 21, 14>>
Calljclcod4f_49(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3923, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3981, Val(c), Undefined, Argumentsjclcod4f_48(c.s, ctx), Units3923)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units1695, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_49(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3982 == <<4588, 55407, 22, 20>>
Calljclcod4f_52(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3982, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1698)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units3966, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_52(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_54(s, ctx) ==
  LET r == LocalValue(s, 2, Units1695) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2050), TRUE, Empty))
Units3983 == <<4588, 55407, 23, 25>>
Units3984 == StringUnits("it.return")
Calljclcod4f_55(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_54(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3983, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units3984)
Declarejclcod4f_56(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units3968, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_55(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3985 == <<4588, 55407, 24, 10>>
Calljclcod4f_58(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3985, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>), Units3970)
Units3986 == <<4588, 55407, 25, 20>>
Calljclcod4f_60(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3986, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1698)
Declarejclcod4f_61(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units3972, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_60(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3987 == <<4588, 55407, 27, 25>>
Argumentsjclcod4f_64(s, ctx) ==
  LET a1 == MemberValuejclcod4f_24(s, ctx, Units3987) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3988 == <<4588, 55407, 27, 12>>
Calljclcod4f_65(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units363, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3988, Val(c), Undefined, Argumentsjclcod4f_64(c.s, ctx), Units363)
Binaryjclcod4f_66(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_65(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units2214)))
Units3989 == <<4588, 55407, 27, 52>>
Argumentsjclcod4f_68(s, ctx) ==
  LET a1 == MemberValuejclcod4f_28(s, ctx, Units3989) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3990 == <<4588, 55407, 27, 40>>
Calljclcod4f_69(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units363, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3990, Val(c), Undefined, Argumentsjclcod4f_68(c.s, ctx), Units363)
Binaryjclcod4f_70(s, ctx) ==
  LET r == Binaryjclcod4f_66(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_69(r.s, ctx)))
Binaryjclcod4f_71(s, ctx) ==
  LET r == Binaryjclcod4f_70(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units2214)))
Units3991 == <<4588, 55407, 27, 102>>
Argumentsjclcod4f_74(s, ctx) ==
  LET a1 == MemberValuejclcod4f_34(s, ctx, Units3991) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3992 == <<4588, 55407, 27, 89>>
Calljclcod4f_75(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units363, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3992, Val(c), Undefined, Argumentsjclcod4f_74(c.s, ctx), Units363)
Units3993 == <<4588, 55407, 27, 73>>
Conditionaljclcod4f_76(s, ctx) ==
  LET r == MemberValuejclcod4f_33(s, ctx, Units3993) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units1699)) ELSE GetValueThen(Calljclcod4f_75(r.s, ctx))
Binaryjclcod4f_77(s, ctx) ==
  LET r == Binaryjclcod4f_71(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Conditionaljclcod4f_76(r.s, ctx))
Assignjclcod4f_78(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3959, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_77(t.s, ctx))
Statementsjclcod4f_80(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_50(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_53(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_56(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_58(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Declarejclcod4f_61(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_23(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Assignjclcod4f_78(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  StatementResult(Assignjclcod4f_40(q8.s, ctx), Val(q8))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_80(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 339, 678>>, naming |-> [naming |-> "static", sfi |-> Units3962, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_81(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_82(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3962, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_81(l1.s, ctx, Str(Units3962))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_83(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3958, TRUE, <<>>))
Binaryjclcod4f_84(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3959, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3960, TRUE, <<>>))
Logicaljclcod4f_85(s, ctx) ==
  LET r == Unaryjclcod4f_83(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_84(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 679, 714>>, naming |-> [naming |-> "static", sfi |-> Units3963, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_86(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_87(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3963, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_86(l1.s, ctx, Str(Units3963))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty, Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_85(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 112, 112, 101, 110, 100, 65, 102, 116, 101, 114, 69, 110, 100>>, converted, {})
appendAfterEnd == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 112, 112, 101, 110, 100, 65, 102, 116, 101, 114, 67, 108, 111, 115, 101>>, converted, {})
appendAfterClose == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 116, 97, 121, 115, 70, 105, 110, 105, 115, 104, 101, 100>>, converted.args)
staysFinished == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ appendAfterEnd
        \/ appendAfterClose
Spec == /\ Init
        /\ [][Next]_vars
====
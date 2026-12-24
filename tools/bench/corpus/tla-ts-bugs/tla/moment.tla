---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 372
Units4 == StringUnits("apply")
Units77 == StringUnits("format")
Units82 == StringUnits("utc")
Units322 == StringUnits("sign")
Units443 == StringUnits("0")
Units654 == StringUnits("1")
Units662 == StringUnits("months")
Unarynve86xys_1320(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units967 == StringUnits("add")
Units1475 == StringUnits("2")
Units1943 == StringUnits("duration")
Units1960 == StringUnits("days")
Units2011 == StringUnits("clone")
Units2443 == StringUnits("toISOString")
Units2463 == StringUnits("moment")
Units2468 == StringUnits("moment.utc")
Units3560 == StringUnits("YYYY-MM-DD")
Units3896 == StringUnits("original")
Units3897 == StringUnits("restored")
Units3898 == StringUnits("expected")
Units3899 == StringUnits("applyMinus29Days")
Units3900 == StringUnits("keepsDate")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3896, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3897, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3898, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3901 == StringUnits("reverse")
Units3902 == StringUnits("2023-12-31")
Units3903 == StringUnits("2024-01-02")
Conditionaljclcod4f_5(s, ctx) ==
  LET r == LocalValue(s, 2, Units3901) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units3902)) ELSE Ok(r.s, Str(Units3903))
Units3904 == StringUnits("february")
Units3905 == StringUnits("2024-01-31")
Conditionaljclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units3904) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units3905)) ELSE Conditionaljclcod4f_5(r.s, ctx)
Assignjclcod4f_7(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3898, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_6(t.s, ctx))
Conditionaljclcod4f_9(s, ctx) ==
  LET r == LocalValue(s, 2, Units3901) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Unarynve86xys_1320(r.s, ctx) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units322, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_9(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_11(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_12(s, ctx) ==
  LET r == Unaryjclcod4f_11(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", LocalValue(r.s, 3, Units322))
Objectjclcod4f_13(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units662), LocalValue(o.s, 3, Units322)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units1960), Binaryjclcod4f_12(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == Objectjclcod4f_13(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_15(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2463, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1943), TRUE, Empty))
Units3906 == <<4588, 55407, 10, 24>>
Units3907 == StringUnits("moment.duration")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3906, Val(c).f, Val(c).this, Argumentsjclcod4f_14(c.s, ctx), Units3907)
Units3908 == StringUnits("delta")
Declarejclcod4f_17(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units3908, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_16(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 4, Units3908) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2443), TRUE, Empty))
Units3909 == <<4588, 55407, 11, 39>>
Units3910 == StringUnits("delta.toISOString")
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3909, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units3910)
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_19(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3911 == <<4588, 55407, 11, 24>>
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3911, Val(c).f, Val(c).this, Argumentsjclcod4f_20(c.s, ctx), Units3907)
Units3912 == StringUnits("saved")
Declarejclcod4f_23(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units3912, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_22(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Conditionaljclcod4f_24(s, ctx) ==
  LET r == LocalValue(s, 1, Units3904) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))
Arrayjclcod4f_25(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units443), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2024, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units654), Conditionaljclcod4f_24(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units1475), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == Arrayjclcod4f_25(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_27(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2463, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units82), TRUE, Empty))
Units3913 == <<4588, 55407, 12, 24>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3913, Val(c).f, Val(c).this, Argumentsjclcod4f_26(c.s, ctx), Units2468)
Units3914 == StringUnits("start")
Declarejclcod4f_29(s, ctx) ==
  LET l1 == Ok(s, LocalReference(6, TRUE, Units3914, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_28(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == LocalValue(s, 4, Units3908) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_31(s, ctx) ==
  LET r == LocalValue(s, 6, Units3914) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2011), TRUE, Empty))
Units3915 == <<4588, 55407, 13, 20>>
Units3916 == StringUnits("start.clone")
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3915, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units3916)
Memberjclcod4f_33(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_32(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units967), TRUE, Empty))
Units3917 == <<4588, 55407, 13, 28>>
Calljclcod4f_34(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_33(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3917, Val(c).f, Val(c).this, Argumentsjclcod4f_30(c.s, ctx))
Memberjclcod4f_35(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_34(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units77), TRUE, Empty))
Units3918 == <<4588, 55407, 13, 39>>
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3918, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3560)>>))
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3896, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_36(t.s, ctx)))
Argumentsjclcod4f_38(s, ctx) ==
  LET a1 == LocalValue(s, 5, Units3912) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3919 == <<4588, 55407, 14, 20>>
Calljclcod4f_40(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3919, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units3916)
Memberjclcod4f_41(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_40(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units967), TRUE, Empty))
Units3920 == <<4588, 55407, 14, 28>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_41(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3920, Val(c).f, Val(c).this, Argumentsjclcod4f_38(c.s, ctx))
Memberjclcod4f_43(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_42(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units77), TRUE, Empty))
Units3921 == <<4588, 55407, 14, 39>>
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_43(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3921, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3560)>>))
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3897, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_44(t.s, ctx)))
Statementsjclcod4f_46(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_7(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_10(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_17(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_23(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_29(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_37(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_45(q6.s, ctx), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_46(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 455>>, naming |-> [naming |-> "static", sfi |-> Units4, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units4))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3922 == StringUnits("2024-01-03")
Assignjclcod4f_49(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3898, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units3922)))
Unaryjclcod4f_50(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 29, m |-> <<>>, e |-> 0])))
Objectjclcod4f_51(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units662), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units1960), Unaryjclcod4f_50(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_52(s, ctx) ==
  LET a1 == Objectjclcod4f_51(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3923 == <<4588, 55407, 19, 24>>
Calljclcod4f_54(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3923, Val(c).f, Val(c).this, Argumentsjclcod4f_52(c.s, ctx), Units3907)
Declarejclcod4f_55(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units3908, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_54(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_56(s, ctx) ==
  LET r == LocalValue(s, 1, Units3908) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2443), TRUE, Empty))
Units3924 == <<4588, 55407, 20, 39>>
Calljclcod4f_57(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_56(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3924, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units3910)
Argumentsjclcod4f_58(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_57(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3925 == <<4588, 55407, 20, 24>>
Calljclcod4f_60(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3925, Val(c).f, Val(c).this, Argumentsjclcod4f_58(c.s, ctx), Units3907)
Declarejclcod4f_61(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units3912, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_60(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_62(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units443), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2024, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units654), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units1475), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_63(s, ctx) ==
  LET a1 == Arrayjclcod4f_62(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3926 == <<4588, 55407, 21, 24>>
Calljclcod4f_65(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3926, Val(c).f, Val(c).this, Argumentsjclcod4f_63(c.s, ctx), Units2468)
Declarejclcod4f_66(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units3914, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_65(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_67(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units3908) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_68(s, ctx) ==
  LET r == LocalValue(s, 3, Units3914) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2011), TRUE, Empty))
Units3927 == <<4588, 55407, 22, 20>>
Calljclcod4f_69(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_68(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3927, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units3916)
Memberjclcod4f_70(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_69(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units967), TRUE, Empty))
Units3928 == <<4588, 55407, 22, 28>>
Calljclcod4f_71(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_70(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3928, Val(c).f, Val(c).this, Argumentsjclcod4f_67(c.s, ctx))
Memberjclcod4f_72(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_71(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units77), TRUE, Empty))
Units3929 == <<4588, 55407, 22, 39>>
Calljclcod4f_73(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_72(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3929, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3560)>>))
Assignjclcod4f_74(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3896, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_73(t.s, ctx)))
Argumentsjclcod4f_75(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units3912) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3930 == <<4588, 55407, 23, 20>>
Calljclcod4f_77(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_68(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3930, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units3916)
Memberjclcod4f_78(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_77(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units967), TRUE, Empty))
Units3931 == <<4588, 55407, 23, 28>>
Calljclcod4f_79(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_78(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3931, Val(c).f, Val(c).this, Argumentsjclcod4f_75(c.s, ctx))
Memberjclcod4f_80(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_79(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units77), TRUE, Empty))
Units3932 == <<4588, 55407, 23, 39>>
Calljclcod4f_81(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_80(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units3932, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units3560)>>))
Assignjclcod4f_82(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3897, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_81(t.s, ctx)))
Statementsjclcod4f_83(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_49(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_55(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_61(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_66(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_74(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_82(q5.s, ctx), Val(q5))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_83(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 456, 766>>, naming |-> [naming |-> "static", sfi |-> Units3899, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_84(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_85(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3899, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_84(l1.s, ctx, Str(Units3899))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_86(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3896, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3897, TRUE, <<>>))
Binaryjclcod4f_87(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3897, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3898, TRUE, <<>>))
Logicaljclcod4f_88(s, ctx) ==
  LET r == Binaryjclcod4f_86(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_87(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 767, 818>>, naming |-> [naming |-> "static", sfi |-> Units3900, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_89(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_90(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3900, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_89(l1.s, ctx, Str(Units3900))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_88(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
            e2 == Convert1(e1.s, a[3])
        IN [s |-> e2.s, args |-> <<e1.v, e2.v>>]
  IN FaultActionOf(s, <<97, 112, 112, 108, 121>>, converted, {}, a, "apply throws: ", ", at model.ts:7")
apply(february, reverse) == heap' \in ApplyTo(Step2, <<heap, february, reverse>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 112, 112, 108, 121, 77, 105, 110, 117, 115, 50, 57, 68, 97, 121, 115>>, converted, {}, a, "applyMinus29Days throws: ", ", at model.ts:17")
applyMinus29Days == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 68, 97, 116, 101>>, converted.args)
keepsDate == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ \E february \in BOOLEAN, reverse \in BOOLEAN : apply(february, reverse)
        \/ applyMinus29Days
Spec == /\ Init
        /\ [][Next]_vars
====
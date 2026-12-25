---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 794
Units107 == StringUnits("1")
Units109 == StringUnits("2")
Units161 == StringUnits("StrictEqualityComparer")
Units195 == StringUnits("except")
Units222 == StringUnits("join")
Units262 == StringUnits("selectMany")
Units297 == StringUnits("toArray")
Units597 == StringUnits("from")
Units784 == StringUnits("b")
Units785 == StringUnits("a")
Units1042 == StringUnits("0")
Units1546 == StringUnits("result")
Units1636 == StringUnits("bind")
Units4081 == StringUnits("tested")
Units4082 == StringUnits("expected")
Units4083 == StringUnits("exportedComparer")
Units4084 == StringUnits("inlineComparer")
Units4085 == StringUnits("defaultComparer")
Units4086 == StringUnits("boundMethod")
Units4087 == StringUnits("strictDifference")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4081, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1546, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4082, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4081, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units4088 == StringUnits("NaN")
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1042), IdentifierValue(a.s, ctx.lex, Units4088, TRUE, <<>>)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == IdentifierValue(a1.s, ctx.lex, Units161, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1042), IdentifierValue(a.s, ctx.lex, Units4088, TRUE, <<>>)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units107), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4089 == <<4588, 55407, 9, 12>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units597, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4089, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units597)
Memberjclcod4f_11(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units195), TRUE, Empty))
Units4090 == <<4588, 55407, 9, 27>>
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4090, Val(c).f, Val(c).this, Argumentsjclcod4f_7(c.s, ctx))
Memberjclcod4f_13(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units297), TRUE, Empty))
Units4091 == <<4588, 55407, 9, 65>>
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4091, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Memberjclcod4f_15(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_14(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units222), TRUE, Empty))
Units4092 == <<4588, 55407, 9, 75>>
Units4093 == StringUnits(",")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4092, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units4093)>>))
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1546, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_16(t.s, ctx)))
Units4094 == StringUnits("NaN,2")
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4082, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units4094)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_17(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 133>>, naming |-> [naming |-> "static", sfi |-> Units4083, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4083, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units4083))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_24(s, ctx) ==
  LET r == LocalValue(s, 1, Units785) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", LocalValue(r.s, 2, Units784))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_24(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 199, 215>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrowjclcod4f_25(a1.s, ctx, EmptyStr) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units4095 == <<4588, 55407, 15, 12>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units597, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4095, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units597)
Memberjclcod4f_30(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_29(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units195), TRUE, Empty))
Units4096 == <<4588, 55407, 15, 27>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4096, Val(c).f, Val(c).this, Argumentsjclcod4f_26(c.s, ctx))
Memberjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units297), TRUE, Empty))
Units4097 == <<4588, 55407, 15, 60>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4097, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Memberjclcod4f_34(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_33(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units222), TRUE, Empty))
Units4098 == <<4588, 55407, 15, 70>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4098, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units4093)>>))
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1546, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_36(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 134, 261>>, naming |-> [naming |-> "static", sfi |-> Units4084, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4084, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units4084))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_43(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4099 == <<4588, 55407, 21, 12>>
Calljclcod4f_46(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units597, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4099, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units597)
Memberjclcod4f_47(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_46(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units195), TRUE, Empty))
Units4100 == <<4588, 55407, 21, 27>>
Calljclcod4f_48(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_47(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4100, Val(c).f, Val(c).this, Argumentsjclcod4f_43(c.s, ctx))
Memberjclcod4f_49(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_48(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units297), TRUE, Empty))
Units4101 == <<4588, 55407, 21, 41>>
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_49(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4101, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Memberjclcod4f_51(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_50(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units222), TRUE, Empty))
Units4102 == <<4588, 55407, 21, 51>>
Calljclcod4f_52(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_51(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4102, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units4093)>>))
Assignjclcod4f_53(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1546, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_52(t.s, ctx)))
Assignjclcod4f_54(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4082, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units109)))
Statementsjclcod4f_55(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_53(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_54(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 262, 366>>, naming |-> [naming |-> "static", sfi |-> Units4085, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_56(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_57(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4085, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_56(l1.s, ctx, Str(Units4085))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_58(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1042), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units107), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units109), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_59(s, ctx) ==
  LET a1 == Arrayjclcod4f_58(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4103 == <<4588, 55407, 26, 21>>
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units597, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4103, Val(c), Undefined, Argumentsjclcod4f_59(c.s, ctx), Units597)
Units4104 == StringUnits("inventory")
Declarejclcod4f_61(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units4104, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_60(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_62(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units4104) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
MemberValuejclcod4f_63(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units4104) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units195), pos)
Units4105 == <<4588, 55407, 28, 15>>
Memberjclcod4f_64(s, ctx) ==
  LET r == MemberValuejclcod4f_63(s, ctx, Units4105) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1636), TRUE, Empty))
Units4106 == <<4588, 55407, 28, 22>>
Units4107 == StringUnits("inventory.except.bind")
Calljclcod4f_65(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_64(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4106, Val(c).f, Val(c).this, Argumentsjclcod4f_62(c.s, ctx), Units4107)
Units4108 == StringUnits("remaining")
Declarejclcod4f_66(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units4108, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_65(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_68(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units4108) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Arrayjclcod4f_69(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1042), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Arrayjclcod4f_70(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1042), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units107), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_71(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1042), Arrayjclcod4f_69(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units107), Arrayjclcod4f_70(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_72(s, ctx) ==
  LET a1 == Arrayjclcod4f_71(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4109 == <<4588, 55407, 30, 12>>
Calljclcod4f_73(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units597, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4109, Val(c), Undefined, Argumentsjclcod4f_72(c.s, ctx), Units597)
Memberjclcod4f_74(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_73(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units262), TRUE, Empty))
Units4110 == <<4588, 55407, 30, 32>>
Calljclcod4f_75(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_74(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4110, Val(c).f, Val(c).this, Argumentsjclcod4f_68(c.s, ctx))
Memberjclcod4f_76(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_75(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units297), TRUE, Empty))
Units4111 == <<4588, 55407, 30, 54>>
Calljclcod4f_77(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_76(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4111, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Memberjclcod4f_78(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_77(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units222), TRUE, Empty))
Units4112 == <<4588, 55407, 30, 64>>
Calljclcod4f_79(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_78(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4112, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units4093)>>))
Assignjclcod4f_80(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1546, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_79(t.s, ctx)))
Units4113 == StringUnits("1,3,2")
Assignjclcod4f_81(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4082, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units4113)))
Statementsjclcod4f_82(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_61(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_66(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_5(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_80(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_81(q4.s, ctx), Val(q4))
Bodyjclcod4f_5(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_82(s, bodyCtx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 367, 621>>, naming |-> [naming |-> "static", sfi |-> Units4086, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_83(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_84(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4086, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_83(l1.s, ctx, Str(Units4086))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_85(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units4081, TRUE, <<>>))
Binaryjclcod4f_86(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1546, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4082, TRUE, <<>>))
Logicaljclcod4f_87(s, ctx) ==
  LET r == Unaryjclcod4f_85(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_86(r.s, ctx)
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 622, 657>>, naming |-> [naming |-> "static", sfi |-> Units4087, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_88(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_89(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4087, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_88(l1.s, ctx, Str(Units4087))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_19(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_38(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_55(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_5([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_87(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 120, 112, 111, 114, 116, 101, 100, 67, 111, 109, 112, 97, 114, 101, 114>>, converted, {}, a, "exportedComparer throws: ", ", at model.ts:7")
exportedComparer == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<105, 110, 108, 105, 110, 101, 67, 111, 109, 112, 97, 114, 101, 114>>, converted, {}, a, "inlineComparer throws: ", ", at model.ts:13")
inlineComparer == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 101, 102, 97, 117, 108, 116, 67, 111, 109, 112, 97, 114, 101, 114>>, converted, {}, a, "defaultComparer throws: ", ", at model.ts:19")
defaultComparer == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<98, 111, 117, 110, 100, 77, 101, 116, 104, 111, 100>>, converted, {}, a, "boundMethod throws: ", ", at model.ts:25")
boundMethod == heap' \in ApplyTo(Step4, <<heap>>)
Check5(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 116, 114, 105, 99, 116, 68, 105, 102, 102, 101, 114, 101, 110, 99, 101>>, converted.args)
strictDifference == ApplyTo(Check5, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ exportedComparer
        \/ inlineComparer
        \/ defaultComparer
        \/ boundMethod
Spec == /\ Init
        /\ [][Next]_vars
====
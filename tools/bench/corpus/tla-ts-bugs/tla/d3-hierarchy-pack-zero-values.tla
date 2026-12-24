---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 62
Units5 == StringUnits("0")
Units46 == StringUnits("value")
Units48 == StringUnits("children")
Units50 == StringUnits("sum")
Units60 == StringUnits("count")
Units209 == StringUnits("x")
Units76 == StringUnits("root")
Units124 == StringUnits("1")
Units253 == StringUnits("r")
Units258 == StringUnits("y")
Units406 == StringUnits("pack")
Units143 == StringUnits("hierarchy")
MemberValuevhf4lkm0_1(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units148) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units46), pos)
Units474 == StringUnits("size")
Units500 == StringUnits("tested")
Units501 == StringUnits("positive")
Units502 == StringUnits("rootX")
Units503 == StringUnits("rootY")
Units504 == StringUnits("rootRadius")
Units505 == StringUnits("leafX")
Units506 == StringUnits("leafY")
Units507 == StringUnits("leafRadius")
Units508 == StringUnits("secondX")
Units509 == StringUnits("secondY")
Units510 == StringUnits("secondRadius")
Units511 == StringUnits("measure")
Units512 == StringUnits("packLeaves")
Units513 == StringUnits("leafHasPosition")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units500, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units501, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units502, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units503, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units504, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units505, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units506, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units507, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units508, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_11(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units509, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units510, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Typeofjclcod4f_13(s, ctx) ==
  TypeofThen(Ok(s, LocalReference(1, FALSE, Units46, TRUE)))
Units514 == StringUnits("number")
Binaryjclcod4f_14(s, ctx) ==
  LET r == Typeofjclcod4f_13(s, ctx) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units514)))
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units46) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units515 == StringUnits("String")
Units516 == <<4588, 55407, 15, 65>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units515, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units516, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units515)
Conditionaljclcod4f_17(s, ctx) ==
  LET r == Binaryjclcod4f_14(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_16(r.s, ctx)) ELSE Ok(r.s, Str(<<>>))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Conditionaljclcod4f_17(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 66>>, naming |-> [naming |-> "static", sfi |-> Units511, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_18(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units511, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_18(l1.s, ctx, Str(Units511))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units517 == StringUnits("hasValues")
Conditionaljclcod4f_20(s, ctx) ==
  LET r == LocalValue(s, 1, Units517) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0])) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))
Declarejclcod4f_21(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units60, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_20(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units518 == <<4588, 55407, 19, 91>>
Logicaljclcod4f_23(s, ctx) ==
  LET r == MemberValuevhf4lkm0_1(s, ctx, Units518) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Logicaljclcod4f_23(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 209, 227>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_24(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == Arrowjclcod4f_24(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Objectjclcod4f_26(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units46), LocalValue(o.s, 2, Units60)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Arrayjclcod4f_28(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units5), Objectjclcod4f_26(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units124), Objectjclcod4f_26(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Objectjclcod4f_29(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units48), Arrayjclcod4f_28(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == Objectjclcod4f_29(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units519 == <<4588, 55407, 19, 16>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units143, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units519, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units143)
Memberjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units50), TRUE, Empty))
Units520 == <<4588, 55407, 19, 78>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units520, Val(c).f, Val(c).this, Argumentsjclcod4f_25(c.s, ctx))
Declarejclcod4f_34(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units76, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_33(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_35(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units76) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Arrayjclcod4f_36(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units5), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 200, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units124), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_37(s, ctx) ==
  LET a1 == Arrayjclcod4f_36(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units521 == <<4588, 55407, 20, 3>>
Calljclcod4f_38(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units406, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units521, Val(c), Undefined, Ok(c.s, <<>>), Units406)
Memberjclcod4f_39(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_38(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units474), TRUE, Empty))
Units522 == <<4588, 55407, 20, 10>>
Calljclcod4f_40(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_39(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units522, Val(c).f, Val(c).this, Argumentsjclcod4f_37(c.s, ctx))
Units523 == <<4588, 55407, 20, 26>>
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_40(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units523, Val(c).f, Val(c).this, Argumentsjclcod4f_35(c.s, ctx))
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units500, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Assignjclcod4f_43(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units501, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units517))
MemberValuejclcod4f_44(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units76) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units209), pos)
Units524 == <<4588, 55407, 23, 24>>
Argumentsjclcod4f_45(s, ctx) ==
  LET a1 == MemberValuejclcod4f_44(s, ctx, Units524) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units525 == <<4588, 55407, 23, 11>>
Calljclcod4f_46(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units511, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units525, Val(c), Undefined, Argumentsjclcod4f_45(c.s, ctx), Units511)
Assignjclcod4f_47(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units502, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_46(t.s, ctx)))
MemberValuejclcod4f_48(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units76) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units258), pos)
Units526 == <<4588, 55407, 24, 24>>
Argumentsjclcod4f_49(s, ctx) ==
  LET a1 == MemberValuejclcod4f_48(s, ctx, Units526) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units527 == <<4588, 55407, 24, 11>>
Calljclcod4f_50(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units511, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units527, Val(c), Undefined, Argumentsjclcod4f_49(c.s, ctx), Units511)
Assignjclcod4f_51(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units503, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_50(t.s, ctx)))
MemberValuejclcod4f_52(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units76) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units253), pos)
Units528 == <<4588, 55407, 25, 29>>
Argumentsjclcod4f_53(s, ctx) ==
  LET a1 == MemberValuejclcod4f_52(s, ctx, Units528) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units529 == <<4588, 55407, 25, 16>>
Calljclcod4f_54(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units511, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units529, Val(c), Undefined, Argumentsjclcod4f_53(c.s, ctx), Units511)
Assignjclcod4f_55(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units504, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_54(t.s, ctx)))
MemberValuejclcod4f_56(s, ctx, pos) ==
  LET r == LocalValue(s, 3, Units76) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units48), pos)
Units530 == <<4588, 55407, 26, 24>>
Memberjclcod4f_57(s, ctx) ==
  LET r == MemberValuejclcod4f_56(s, ctx, Units530) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_58(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_57(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units209), pos)
Units531 == <<4588, 55407, 26, 36>>
Argumentsjclcod4f_59(s, ctx) ==
  LET a1 == MemberValuejclcod4f_58(s, ctx, Units531) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units532 == <<4588, 55407, 26, 11>>
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units511, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units532, Val(c), Undefined, Argumentsjclcod4f_59(c.s, ctx), Units511)
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units505, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_60(t.s, ctx)))
Units533 == <<4588, 55407, 27, 24>>
Memberjclcod4f_63(s, ctx) ==
  LET r == MemberValuejclcod4f_56(s, ctx, Units533) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_64(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_63(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units258), pos)
Units534 == <<4588, 55407, 27, 36>>
Argumentsjclcod4f_65(s, ctx) ==
  LET a1 == MemberValuejclcod4f_64(s, ctx, Units534) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units535 == <<4588, 55407, 27, 11>>
Calljclcod4f_66(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units511, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units535, Val(c), Undefined, Argumentsjclcod4f_65(c.s, ctx), Units511)
Assignjclcod4f_67(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units506, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_66(t.s, ctx)))
Units536 == <<4588, 55407, 28, 29>>
Memberjclcod4f_69(s, ctx) ==
  LET r == MemberValuejclcod4f_56(s, ctx, Units536) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_70(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_69(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units253), pos)
Units537 == <<4588, 55407, 28, 41>>
Argumentsjclcod4f_71(s, ctx) ==
  LET a1 == MemberValuejclcod4f_70(s, ctx, Units537) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units538 == <<4588, 55407, 28, 16>>
Calljclcod4f_72(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units511, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units538, Val(c), Undefined, Argumentsjclcod4f_71(c.s, ctx), Units511)
Assignjclcod4f_73(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units507, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_72(t.s, ctx)))
Units539 == <<4588, 55407, 29, 26>>
Memberjclcod4f_75(s, ctx) ==
  LET r == MemberValuejclcod4f_56(s, ctx, Units539) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_76(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_75(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units209), pos)
Units540 == <<4588, 55407, 29, 38>>
Argumentsjclcod4f_77(s, ctx) ==
  LET a1 == MemberValuejclcod4f_76(s, ctx, Units540) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units541 == <<4588, 55407, 29, 13>>
Calljclcod4f_78(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units511, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units541, Val(c), Undefined, Argumentsjclcod4f_77(c.s, ctx), Units511)
Assignjclcod4f_79(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units508, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_78(t.s, ctx)))
Units542 == <<4588, 55407, 30, 26>>
Memberjclcod4f_81(s, ctx) ==
  LET r == MemberValuejclcod4f_56(s, ctx, Units542) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_82(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_81(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units258), pos)
Units543 == <<4588, 55407, 30, 38>>
Argumentsjclcod4f_83(s, ctx) ==
  LET a1 == MemberValuejclcod4f_82(s, ctx, Units543) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units544 == <<4588, 55407, 30, 13>>
Calljclcod4f_84(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units511, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units544, Val(c), Undefined, Argumentsjclcod4f_83(c.s, ctx), Units511)
Assignjclcod4f_85(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units509, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_84(t.s, ctx)))
Units545 == <<4588, 55407, 31, 31>>
Memberjclcod4f_87(s, ctx) ==
  LET r == MemberValuejclcod4f_56(s, ctx, Units545) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_88(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_87(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units253), pos)
Units546 == <<4588, 55407, 31, 43>>
Argumentsjclcod4f_89(s, ctx) ==
  LET a1 == MemberValuejclcod4f_88(s, ctx, Units546) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units547 == <<4588, 55407, 31, 18>>
Calljclcod4f_90(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units511, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units547, Val(c), Undefined, Argumentsjclcod4f_89(c.s, ctx), Units511)
Assignjclcod4f_91(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units510, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_90(t.s, ctx)))
Statementsjclcod4f_92(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_21(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_34(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_41(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_42(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_43(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_47(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_51(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Assignjclcod4f_55(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  LET q9 == StatementResult(Assignjclcod4f_61(q8.s, ctx), Val(q8)) IN IF IsAbrupt(q9) THEN q9 ELSE
  LET q10 == StatementResult(Assignjclcod4f_67(q9.s, ctx), Val(q9)) IN IF IsAbrupt(q10) THEN q10 ELSE
  LET q11 == StatementResult(Assignjclcod4f_73(q10.s, ctx), Val(q10)) IN IF IsAbrupt(q11) THEN q11 ELSE
  LET q12 == StatementResult(Assignjclcod4f_79(q11.s, ctx), Val(q11)) IN IF IsAbrupt(q12) THEN q12 ELSE
  LET q13 == StatementResult(Assignjclcod4f_85(q12.s, ctx), Val(q12)) IN IF IsAbrupt(q13) THEN q13 ELSE
  StatementResult(Assignjclcod4f_91(q13.s, ctx), Val(q13))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_92(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 67, 641>>, naming |-> [naming |-> "static", sfi |-> Units512, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_93(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_94(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units512, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_93(l1.s, ctx, Str(Units512))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_95(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units500, TRUE, <<>>))
Units548 == StringUnits("100")
Binaryjclcod4f_96(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units502, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units548)))
Units549 == StringUnits("50")
Binaryjclcod4f_97(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units503, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units549)))
Logicaljclcod4f_98(s, ctx) ==
  LET r == Binaryjclcod4f_96(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_97(r.s, ctx)
Binaryjclcod4f_99(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units506, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units549)))
Logicaljclcod4f_100(s, ctx) ==
  LET r == Logicaljclcod4f_98(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_99(r.s, ctx)
Binaryjclcod4f_101(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units509, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units549)))
Logicaljclcod4f_102(s, ctx) ==
  LET r == Logicaljclcod4f_100(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_101(r.s, ctx)
Binaryjclcod4f_103(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units504, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units549)))
Binaryjclcod4f_104(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units505, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(<<55, 53>>)))
Logicaljclcod4f_105(s, ctx) ==
  LET r == Binaryjclcod4f_103(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_104(r.s, ctx)
Binaryjclcod4f_106(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units508, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(<<49, 50, 53>>)))
Logicaljclcod4f_107(s, ctx) ==
  LET r == Logicaljclcod4f_105(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_106(r.s, ctx)
Units550 == StringUnits("25")
Binaryjclcod4f_108(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units507, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units550)))
Logicaljclcod4f_109(s, ctx) ==
  LET r == Logicaljclcod4f_107(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_108(r.s, ctx)
Binaryjclcod4f_110(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units510, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units550)))
Logicaljclcod4f_111(s, ctx) ==
  LET r == Logicaljclcod4f_109(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_110(r.s, ctx)
Binaryjclcod4f_112(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units504, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units5)))
Binaryjclcod4f_113(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units505, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units548)))
Logicaljclcod4f_114(s, ctx) ==
  LET r == Binaryjclcod4f_112(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_113(r.s, ctx)
Binaryjclcod4f_115(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units508, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units548)))
Logicaljclcod4f_116(s, ctx) ==
  LET r == Logicaljclcod4f_114(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_115(r.s, ctx)
Binaryjclcod4f_117(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units507, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units5)))
Logicaljclcod4f_118(s, ctx) ==
  LET r == Logicaljclcod4f_116(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_117(r.s, ctx)
Binaryjclcod4f_119(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units510, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units5)))
Logicaljclcod4f_120(s, ctx) ==
  LET r == Logicaljclcod4f_118(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_119(r.s, ctx)
Conditionaljclcod4f_121(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units501, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Logicaljclcod4f_111(r.s, ctx) ELSE Logicaljclcod4f_120(r.s, ctx)
Logicaljclcod4f_122(s, ctx) ==
  LET r == Logicaljclcod4f_102(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Conditionaljclcod4f_121(r.s, ctx)
Logicaljclcod4f_123(s, ctx) ==
  LET r == Unaryjclcod4f_95(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_122(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 642, 997>>, naming |-> [naming |-> "static", sfi |-> Units513, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_124(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_125(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units513, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_124(l1.s, ctx, Str(Units513))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_123(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
        IN [s |-> e1.s, args |-> <<e1.v>>]
  IN FaultActionOf(s, <<112, 97, 99, 107, 76, 101, 97, 118, 101, 115>>, converted, {}, a, "packLeaves throws: ", ", at model.ts:17")
packLeaves(hasValues) == heap' \in ApplyTo(Step2, <<heap, hasValues>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 101, 97, 102, 72, 97, 115, 80, 111, 115, 105, 116, 105, 111, 110>>, converted.args)
leafHasPosition == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \E hasValues \in BOOLEAN : packLeaves(hasValues)
Spec == /\ Init
        /\ [][Next]_vars
====
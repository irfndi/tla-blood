---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units3 == StringUnits("number")
Units33 == StringUnits("length")
Units37 == StringUnits("1")
Units26 == StringUnits("x")
Objectjclcod4f_2(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Units31 == StringUnits("filter")
Units9 == StringUnits("expected")
Units24 == StringUnits("createNthRoots")
Units6 == StringUnits("nthRoots")
Units23 == StringUnits("config")
Units2 == StringUnits("typed")
Units5 == StringUnits("divideScalar")
Units1 == StringUnits("Complex")
Units27 == StringUnits("re")
Units35 == StringUnits("String")
Units8 == StringUnits("result")
Units19 == StringUnits("createNumeric")
Units4 == StringUnits("numeric")
Units17 == StringUnits("createNumber")
Units15 == StringUnits("createTyped")
Units13 == StringUnits("createComplexClass")
Units21 == StringUnits("createDivideScalar")
Units7 == StringUnits("tested")
Units10 == StringUnits("negativeImaginary")
Units11 == StringUnits("positiveImaginary")
Units12 == StringUnits("oneRightVertex")
Argumentsjclcod4f_3(s, ctx) ==
  LET a1 == Objectjclcod4f_2(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units14 == <<4588, 55407, 9, 17>>
Calljclcod4f_4(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units13, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units14, Val(c), Undefined, Argumentsjclcod4f_3(c.s, ctx), Units13)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_4(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1), IdentifierValue(o.s, ctx.lex, Units1, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Objectjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units16 == <<4588, 55407, 10, 15>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units15, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units16, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units15)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_8(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_10(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), IdentifierValue(o.s, ctx.lex, Units2, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Objectjclcod4f_10(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units18 == <<4588, 55407, 12, 16>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units17, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units18, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units17)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_12(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_14(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units3), IdentifierValue(o.s, ctx.lex, Units3, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == Objectjclcod4f_14(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units20 == <<4588, 55407, 13, 17>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units20, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units19)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_16(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_18(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), IdentifierValue(o.s, ctx.lex, Units2, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units4), IdentifierValue(p1.s, ctx.lex, Units4, TRUE, <<>>)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_19(s, ctx) ==
  LET a1 == Objectjclcod4f_18(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units22 == <<4588, 55407, 14, 22>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units21, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units22, Val(c), Undefined, Argumentsjclcod4f_19(c.s, ctx), Units21)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_20(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_22(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1), IdentifierValue(o.s, ctx.lex, Units1, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units2), IdentifierValue(p1.s, ctx.lex, Units2, TRUE, <<>>)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units5), IdentifierValue(p2.s, ctx.lex, Units5, TRUE, <<>>)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units23), IdentifierValue(p3.s, ctx.lex, Units23, TRUE, <<>>)) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Argumentsjclcod4f_23(s, ctx) ==
  LET a1 == Objectjclcod4f_22(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units25 == <<4588, 55407, 16, 18>>
Calljclcod4f_24(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units24, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units25, Val(c), Undefined, Argumentsjclcod4f_23(c.s, ctx), Units24)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_24(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units26) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units27), pos)
Units28 == <<4588, 55407, 24, 65>>
Binaryjclcod4f_31(s, ctx) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units28) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_31(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 83, 95>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == Arrowjclcod4f_32(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Unaryjclcod4f_34(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_35(s, ctx) ==
  LET a2 == Unaryjclcod4f_34(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a2)>>)
Units29 == <<4588, 55407, 24, 28>>
Newjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units29, Val(r), Argumentsjclcod4f_35(r.s, ctx), Units1)
Argumentsjclcod4f_37(s, ctx) ==
  LET a1 == Newjclcod4f_36(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>)
Units30 == <<4588, 55407, 24, 19>>
Calljclcod4f_38(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units30, Val(c), Undefined, Argumentsjclcod4f_37(c.s, ctx), Units6)
Memberjclcod4f_39(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_38(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units31), TRUE, Empty))
Units32 == <<4588, 55407, 24, 51>>
Calljclcod4f_40(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_39(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units32, Val(c).f, Val(c).this, Argumentsjclcod4f_33(c.s, ctx))
MemberValuejclcod4f_41(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_40(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units33), pos)
Units34 == <<4588, 55407, 24, 73>>
Argumentsjclcod4f_42(s, ctx) ==
  LET a1 == MemberValuejclcod4f_41(s, ctx, Units34) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units36 == <<4588, 55407, 24, 12>>
Calljclcod4f_43(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units35, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units36, Val(c), Undefined, Argumentsjclcod4f_42(c.s, ctx), Units35)
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_43(t.s, ctx)))
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units37)))
Statementsjclcod4f_46(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_29(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_44(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_45(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 125>>, naming |-> [naming |-> "static", sfi |-> Units10, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units10))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units38 == <<4588, 55407, 30, 64>>
Binaryjclcod4f_51(s, ctx) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units38) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_51(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 207, 219>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_53(s, ctx) ==
  LET a1 == Arrowjclcod4f_52(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units39 == <<4588, 55407, 30, 28>>
Newjclcod4f_54(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units39, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0])>>), Units1)
Argumentsjclcod4f_55(s, ctx) ==
  LET a1 == Newjclcod4f_54(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>)
Units40 == <<4588, 55407, 30, 19>>
Calljclcod4f_56(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units40, Val(c), Undefined, Argumentsjclcod4f_55(c.s, ctx), Units6)
Memberjclcod4f_57(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_56(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units31), TRUE, Empty))
Units41 == <<4588, 55407, 30, 50>>
Calljclcod4f_58(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_57(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units41, Val(c).f, Val(c).this, Argumentsjclcod4f_53(c.s, ctx))
MemberValuejclcod4f_59(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_58(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units33), pos)
Units42 == <<4588, 55407, 30, 72>>
Argumentsjclcod4f_60(s, ctx) ==
  LET a1 == MemberValuejclcod4f_59(s, ctx, Units42) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units43 == <<4588, 55407, 30, 12>>
Calljclcod4f_61(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units35, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units43, Val(c), Undefined, Argumentsjclcod4f_60(c.s, ctx), Units35)
Assignjclcod4f_62(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_61(t.s, ctx)))
Statementsjclcod4f_64(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_29(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_62(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_45(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 126, 249>>, naming |-> [naming |-> "static", sfi |-> Units11, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_65(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_66(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units11, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_65(l1.s, ctx, Str(Units11))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_67(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>))
Binaryjclcod4f_68(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units8, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units9, TRUE, <<>>))
Logicaljclcod4f_69(s, ctx) ==
  LET r == Unaryjclcod4f_67(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_68(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 250, 285>>, naming |-> [naming |-> "static", sfi |-> Units12, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_70(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_71(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_70(l1.s, ctx, Str(Units12))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_46(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_64(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_69(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 101, 103, 97, 116, 105, 118, 101, 73, 109, 97, 103, 105, 110, 97, 114, 121>>, converted, {})
negativeImaginary == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 111, 115, 105, 116, 105, 118, 101, 73, 109, 97, 103, 105, 110, 97, 114, 121>>, converted, {})
positiveImaginary == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<111, 110, 101, 82, 105, 103, 104, 116, 86, 101, 114, 116, 101, 120>>, converted.args)
oneRightVertex == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ negativeImaginary
        \/ positiveImaginary
Spec == /\ Init
        /\ [][Next]_vars
====
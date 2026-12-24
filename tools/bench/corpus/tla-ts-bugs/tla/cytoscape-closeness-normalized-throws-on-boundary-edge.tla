---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units39 == StringUnits("target")
Units41 == StringUnits("0")
Units42 == StringUnits("1")
Unaryjclcod4f_55(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units43 == StringUnits("2")
Units44 == StringUnits("3")
Units45 == StringUnits("4")
Units33 == StringUnits("a")
Units35 == StringUnits("b")
Units36 == StringUnits("c")
Units3 == StringUnits("cy")
Units32 == StringUnits("id")
Units34 == StringUnits("data")
Units38 == StringUnits("source")
Units47 == StringUnits("elements")
Units51 == StringUnits("not")
Units13 == StringUnits("console")
Units2 == StringUnits("cytoscape")
Units37 == StringUnits("ab")
Units63 == StringUnits("closeness")
Units60 == StringUnits("closenessCentralityNormalized")
Units40 == StringUnits("bc")
Units46 == StringUnits("headless")
Units50 == StringUnits("cy.elements")
Memberjclcod4f_37(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units47), TRUE, Empty))
Units1 == StringUnits("hostConsole")
Units4 == StringUnits("isAExcluded")
Units5 == StringUnits("isCExcluded")
Units6 == StringUnits("closenessOfB")
Units7 == StringUnits("measure")
Units8 == StringUnits("excludeA")
Units9 == StringUnits("includeA")
Units10 == StringUnits("excludeC")
Units11 == StringUnits("includeC")
Units12 == StringUnits("middleNodeIsClosest")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), IdentifierValue(l1.s, ctx.lex, Units13, TRUE, <<>>)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units29 == StringUnits("./module.js")
ImportCalljclcod4f_15(s, ctx) ==
  LET r == Ok(s, Str(Units29)) IN IF IsAbrupt(r) THEN r ELSE LET o == Ok(r.s, Undefined) IN IF IsAbrupt(o) THEN o ELSE HostImportCall(o.s, 300734575, Val(r), Val(o))
Awaitjclcod4f_16(s, ctx) == AwaitThen(GetValueThen(ImportCalljclcod4f_15(s, ctx)))
Resume1(pos, r) ==
  IF IsAbrupt(r)
  THEN r
  ELSE PropertyValue(r.s, Val(r), Str(Units91), pos)
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == Awaitjclcod4f_16(s, ctx)
  IN  IF IsSuspended(r) THEN Pass(r, "Code", <<1, pos>>) ELSE Resume1(pos, r)
Units30 == <<4588, 55407, 9, 49>>
Resume3(l1, susp3) == InitializeReferencedThen(Val(l1), susp3)
Units31 == <<2>>
Resume2(d1) == IF IsAbrupt(d1) THEN d1 ELSE Ok(d1.s, Empty)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE)
  IN
  IF IsAbrupt(l1)
  THEN l1
  ELSE
  LET d1 ==
        LET susp3 == MemberValuejclcod4f_17(l1.s, ctx, Units30)
        IN
        IF IsSuspended(susp3)
        THEN Pass(susp3, "Code", <<3, l1>>)
        ELSE Resume3(l1, susp3)
  IN  IF IsSuspended(d1) THEN Pass(d1, "Code", Units31) ELSE Resume2(d1)
Objectjclcod4f_19(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units32), Ok(o.s, Str(Units33))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units34), Objectjclcod4f_19(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_21(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units32), Ok(o.s, Str(Units35))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_22(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units34), Objectjclcod4f_21(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_23(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units32), Ok(o.s, Str(Units36))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_24(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units34), Objectjclcod4f_23(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_25(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units32), Ok(o.s, Str(Units37))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units38), Ok(p1.s, Str(Units33))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units39), Ok(p2.s, Str(Units35))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Objectjclcod4f_26(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units34), Objectjclcod4f_25(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_27(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units32), Ok(o.s, Str(Units40))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units38), Ok(p1.s, Str(Units35))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units39), Ok(p2.s, Str(Units36))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Objectjclcod4f_28(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units34), Objectjclcod4f_27(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Arrayjclcod4f_29(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units41), Objectjclcod4f_20(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units42), Objectjclcod4f_22(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units43), Objectjclcod4f_24(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units44), Objectjclcod4f_26(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units45), Objectjclcod4f_28(e4.s, ctx)) IN IF IsAbrupt(e5) THEN e5 ELSE
  Ok(e5.s, 5))
Objectjclcod4f_30(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units46), Ok(o.s, True)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units47), Arrayjclcod4f_29(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_31(s, ctx) ==
  LET a1 == Objectjclcod4f_30(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units48 == <<4588, 55407, 11, 12>>
Calljclcod4f_32(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units48, Val(c), Undefined, Argumentsjclcod4f_31(c.s, ctx), Units2)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_32(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units49 == <<4588, 55407, 26, 37>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units49, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units50)
Memberjclcod4f_39(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_38(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units51), TRUE, Empty))
Units52 == <<4588, 55407, 26, 48>>
Units53 == StringUnits("#a")
Calljclcod4f_40(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_39(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units52, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units53)>>))
Units54 == <<4588, 55407, 26, 63>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units54, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units50)
Conditionaljclcod4f_43(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_40(r.s, ctx)) ELSE GetValueThen(Calljclcod4f_42(r.s, ctx))
Units55 == StringUnits("withoutA")
Declarejclcod4f_44(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units55, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_43(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_45(s, ctx) ==
  LET r == LocalValue(s, 1, Units55) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units51), TRUE, Empty))
Units56 == <<4588, 55407, 27, 43>>
Units57 == StringUnits("#c")
Units58 == StringUnits("withoutA.not")
Calljclcod4f_46(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_45(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units56, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units57)>>), Units58)
Conditionaljclcod4f_47(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_46(r.s, ctx)) ELSE LocalValue(r.s, 1, Units55)
Units59 == StringUnits("analysed")
Declarejclcod4f_48(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units59, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_47(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_49(s, ctx) ==
  LET r == LocalValue(s, 2, Units59) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units60), TRUE, Empty))
Units61 == <<4588, 55407, 29, 29>>
Units62 == StringUnits("analysed.closenessCentralityNormalized")
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_49(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units61, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units62)
Memberjclcod4f_51(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_50(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units63), TRUE, Empty))
Units64 == <<4588, 55407, 29, 61>>
Units65 == StringUnits("#b")
Calljclcod4f_52(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_51(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units64, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units65)>>))
Assignjclcod4f_53(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_52(t.s, ctx)))
Statementsjclcod4f_54(s, ctx) ==
  StatementResult(Assignjclcod4f_53(s, ctx), Empty)
Assignjclcod4f_56(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Unaryjclcod4f_55(t.s, ctx))
Statementsjclcod4f_57(s, ctx) ==
  StatementResult(Assignjclcod4f_56(s, ctx), Empty)
Tryjclcod4f_58(s, ctx) ==
  LET r == Statementsjclcod4f_54(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_57(r.s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_59(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_44(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_48(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Tryjclcod4f_58(q2.s, ctx), Val(q2))
Bodyjclcod4f_5(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_59(s, bodyCtx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 64, 334>>, naming |-> [naming |-> "static", sfi |-> Units7, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_60(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_61(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_60(l1.s, ctx, Str(Units7))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Ifjclcod4f_62(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Abrupt(r.s, Completion("return", Undefined, Empty))) ELSE Ok(r.s, Undefined)
Assignjclcod4f_63(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units66 == <<4588, 55407, 38, 3>>
Calljclcod4f_64(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units66, Val(c), Undefined, Ok(c.s, <<>>), Units7)
Statementsjclcod4f_65(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_62(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_63(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_64(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 335, 405>>, naming |-> [naming |-> "static", sfi |-> Units8, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_66(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_67(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_66(l1.s, ctx, Str(Units8))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_68(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, False))
Units67 == <<4588, 55407, 43, 3>>
Calljclcod4f_69(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units67, Val(c), Undefined, Ok(c.s, <<>>), Units7)
Statementsjclcod4f_70(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_68(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_69(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 406, 450>>, naming |-> [naming |-> "static", sfi |-> Units9, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_71(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_72(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_71(l1.s, ctx, Str(Units9))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Ifjclcod4f_73(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Abrupt(r.s, Completion("return", Undefined, Empty))) ELSE Ok(r.s, Undefined)
Assignjclcod4f_74(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units68 == <<4588, 55407, 49, 3>>
Calljclcod4f_75(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units68, Val(c), Undefined, Ok(c.s, <<>>), Units7)
Statementsjclcod4f_76(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_73(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_74(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_75(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 451, 521>>, naming |-> [naming |-> "static", sfi |-> Units10, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_77(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_78(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_77(l1.s, ctx, Str(Units10))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_79(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, False))
Units69 == <<4588, 55407, 54, 3>>
Calljclcod4f_80(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units69, Val(c), Undefined, Ok(c.s, <<>>), Units7)
Statementsjclcod4f_81(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_79(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_80(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_9 == [id |-> CodeBasejclcod4f + 9, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 522, 566>>, naming |-> [naming |-> "static", sfi |-> Units11, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_82(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_9, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_83(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units11, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_82(l1.s, ctx, Str(Units11))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_84(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
CodeRecordjclcod4f_10 == [id |-> CodeBasejclcod4f + 10, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 567, 590>>, naming |-> [naming |-> "static", sfi |-> Units12, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_85(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_10, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_86(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_85(l1.s, ctx, Str(Units12))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_5(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_5([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_65(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_70(i.s, i.ctx)
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_76(i.s, i.ctx)
Codejclcod4f_9(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_81(i.s, i.ctx)
Codejclcod4f_10(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_84(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 120, 99, 108, 117, 100, 101, 65>>, converted, {})
excludeA == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<105, 110, 99, 108, 117, 100, 101, 65>>, converted, {})
includeA == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 120, 99, 108, 117, 100, 101, 67>>, converted, {})
excludeC == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<105, 110, 99, 108, 117, 100, 101, 67>>, converted, {})
includeC == heap' \in ApplyTo(Step4, <<heap>>)
Check5(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 105, 100, 100, 108, 101, 78, 111, 100, 101, 73, 115, 67, 108, 111, 115, 101, 115, 116>>, converted.args)
middleNodeIsClosest == ApplyTo(Check5, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ excludeA
        \/ includeA
        \/ excludeC
        \/ includeC
Spec == /\ Init
        /\ [][Next]_vars
====
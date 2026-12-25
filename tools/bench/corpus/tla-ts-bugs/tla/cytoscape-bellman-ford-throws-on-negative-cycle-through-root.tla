---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units70 == StringUnits("length")
Units38 == StringUnits("target")
Units42 == StringUnits("0")
Units43 == StringUnits("1")
Unaryjclcod4f_65(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units44 == StringUnits("2")
Units45 == StringUnits("3")
Units46 == StringUnits("4")
Units47 == StringUnits("5")
Units60 == StringUnits("root")
Declarationsjclcod4f_63(s, ctx) ==
  LET b1 == [s EXCEPT !.frame[1] = Empty] IN
  b1
Units67 == StringUnits("result")
Units32 == StringUnits("a")
Units34 == StringUnits("b")
Units57 == StringUnits("edge")
Units35 == StringUnits("c")
Units3 == StringUnits("cy")
Units31 == StringUnits("id")
Units33 == StringUnits("data")
Units37 == StringUnits("source")
Units49 == StringUnits("elements")
Units12 == StringUnits("console")
Units2 == StringUnits("cytoscape")
Units41 == StringUnits("ab")
Units62 == StringUnits("directed")
Units39 == StringUnits("weight")
Units68 == StringUnits("negativeWeightCycles")
Units65 == StringUnits("bellmanFord")
Units59 == StringUnits("edge.data")
Units51 == StringUnits("getElementById")
Memberjclcod4f_38(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units51), TRUE, Empty))
Units53 == StringUnits("cy.getElementById")
Units40 == StringUnits("bc")
Units48 == StringUnits("headless")
Units64 == StringUnits("cy.elements")
Memberjclcod4f_54(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units49), TRUE, Empty))
Units1 == StringUnits("hostConsole")
Units4 == StringUnits("cycleWeight")
Units5 == StringUnits("cyclesFound")
Units6 == StringUnits("search")
Units7 == StringUnits("cheapenFirstEdge")
Units8 == StringUnits("cheapenSecondEdge")
Units9 == StringUnits("resetFirstEdge")
Units10 == StringUnits("resetSecondEdge")
Units11 == StringUnits("negativeCycleIsReported")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), IdentifierValue(l1.s, ctx.lex, Units12, TRUE, <<>>)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units28 == StringUnits("./module.js")
ImportCalljclcod4f_15(s, ctx) ==
  LET r == Ok(s, Str(Units28)) IN IF IsAbrupt(r) THEN r ELSE LET o == Ok(r.s, Undefined) IN IF IsAbrupt(o) THEN o ELSE HostImportCall(o.s, 300734575, Val(r), Val(o))
Awaitjclcod4f_16(s, ctx) == AwaitThen(GetValueThen(ImportCalljclcod4f_15(s, ctx)))
Resume1(pos, r) ==
  IF IsAbrupt(r)
  THEN r
  ELSE PropertyValue(r.s, Val(r), Str(Units105), pos)
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == Awaitjclcod4f_16(s, ctx)
  IN  IF IsSuspended(r) THEN Pass(r, "Code", <<1, pos>>) ELSE Resume1(pos, r)
Units29 == <<4588, 55407, 9, 49>>
Resume3(l1, susp3) == InitializeReferencedThen(Val(l1), susp3)
Units30 == <<2>>
Resume2(d1) == IF IsAbrupt(d1) THEN d1 ELSE Ok(d1.s, Empty)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE)
  IN
  IF IsAbrupt(l1)
  THEN l1
  ELSE
  LET d1 ==
        LET susp3 == MemberValuejclcod4f_17(l1.s, ctx, Units29)
        IN
        IF IsSuspended(susp3)
        THEN Pass(susp3, "Code", <<3, l1>>)
        ELSE Resume3(l1, susp3)
  IN  IF IsSuspended(d1) THEN Pass(d1, "Code", Units30) ELSE Resume2(d1)
Objectjclcod4f_19(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units31), Ok(o.s, Str(Units32))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units33), Objectjclcod4f_19(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_21(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units31), Ok(o.s, Str(Units34))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_22(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units33), Objectjclcod4f_21(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_23(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units31), Ok(o.s, Str(Units35))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_24(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units33), Objectjclcod4f_23(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Units36 == StringUnits("ca")
Objectjclcod4f_25(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units31), Ok(o.s, Str(Units36))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units37), Ok(p1.s, Str(Units35))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units38), Ok(p2.s, Str(Units32))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units39), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Objectjclcod4f_26(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units33), Objectjclcod4f_25(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_27(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units31), Ok(o.s, Str(Units40))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units37), Ok(p1.s, Str(Units34))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units38), Ok(p2.s, Str(Units35))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units39), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Objectjclcod4f_28(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units33), Objectjclcod4f_27(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_29(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units31), Ok(o.s, Str(Units41))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units37), Ok(p1.s, Str(Units32))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units38), Ok(p2.s, Str(Units34))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units39), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Objectjclcod4f_30(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units33), Objectjclcod4f_29(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Arrayjclcod4f_31(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units42), Objectjclcod4f_20(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units43), Objectjclcod4f_22(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units44), Objectjclcod4f_24(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units45), Objectjclcod4f_26(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units46), Objectjclcod4f_28(e4.s, ctx)) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(Units47), Objectjclcod4f_30(e5.s, ctx)) IN IF IsAbrupt(e6) THEN e6 ELSE
  Ok(e6.s, 6))
Objectjclcod4f_32(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units48), Ok(o.s, True)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units49), Arrayjclcod4f_31(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == Objectjclcod4f_32(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units50 == <<4588, 55407, 11, 12>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units50, Val(c), Undefined, Argumentsjclcod4f_33(c.s, ctx), Units2)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_34(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units52 == <<4588, 55407, 26, 20>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units52, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units41)>>), Units53)
Memberjclcod4f_40(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units54 == <<4588, 55407, 26, 41>>
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_40(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units54, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units39)>>))
Units55 == <<4588, 55407, 26, 61>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units55, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units40)>>), Units53)
Memberjclcod4f_44(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_43(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units56 == <<4588, 55407, 26, 82>>
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units56, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units39)>>))
Binaryjclcod4f_46(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_41(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_45(r.s, ctx)))
Binaryjclcod4f_47(s, ctx) ==
  LET r == Binaryjclcod4f_46(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_47(t.s, ctx))
Memberjclcod4f_49(s, ctx) ==
  LET r == LocalValue(s, 1, Units57) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units58 == <<4588, 55407, 28, 99>>
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_49(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units58, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units39)>>), Units59)
Bodyjclcod4f_6(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_50(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 264, 292>>, naming |-> [naming |-> "static", sfi |-> Units39, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Units61 == StringUnits("#a")
Objectjclcod4f_52(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units60), Ok(o.s, Str(Units61))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units62), Ok(p1.s, True)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units39), Arrowjclcod4f_51(p2.s, ctx, Str(Units39))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Argumentsjclcod4f_53(s, ctx) ==
  LET a1 == Objectjclcod4f_52(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units63 == <<4588, 55407, 28, 23>>
Calljclcod4f_55(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_54(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units63, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units64)
Memberjclcod4f_56(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_55(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units65), TRUE, Empty))
Units66 == <<4588, 55407, 28, 34>>
Calljclcod4f_57(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_56(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units66, Val(c).f, Val(c).this, Argumentsjclcod4f_53(c.s, ctx))
Declarejclcod4f_58(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units67, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_57(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_59(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units67) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units68), pos)
Units69 == <<4588, 55407, 29, 26>>
MemberValuejclcod4f_60(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_59(s, ctx, Units69) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units70), pos)
Units71 == <<4588, 55407, 29, 47>>
Assignjclcod4f_61(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_60(t.s, ctx, Units71))
Statementsjclcod4f_62(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_58(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_61(q1.s, ctx), Val(q1))
Blockjclcod4f_64(s, ctx) ==
  Statementsjclcod4f_62(Declarationsjclcod4f_63(s, ctx), ctx)
Assignjclcod4f_66(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Unaryjclcod4f_65(t.s, ctx))
Statementsjclcod4f_67(s, ctx) ==
  StatementResult(Assignjclcod4f_66(s, ctx), Empty)
Tryjclcod4f_68(s, ctx) ==
  LET r == Blockjclcod4f_64(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_67(r.s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_69(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_48(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Tryjclcod4f_68(q1.s, ctx), Val(q1))
Bodyjclcod4f_5(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_69(s, bodyCtx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 64, 390>>, naming |-> [naming |-> "static", sfi |-> Units6, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_70(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_71(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_70(l1.s, ctx, Str(Units6))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_72(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_73(s, ctx) ==
  LET a2 == Unaryjclcod4f_72(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units39), Val(a2)>>)
Units72 == <<4588, 55407, 36, 6>>
Calljclcod4f_75(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units72, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units41)>>), Units53)
Memberjclcod4f_76(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_75(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units73 == <<4588, 55407, 36, 27>>
Calljclcod4f_77(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_76(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units73, Val(c).f, Val(c).this, Argumentsjclcod4f_73(c.s, ctx))
Units74 == <<4588, 55407, 37, 3>>
Calljclcod4f_78(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units74, Val(c), Undefined, Ok(c.s, <<>>), Units6)
Statementsjclcod4f_79(s, ctx) ==
  LET q1 == StatementResult(GetValueThen(Calljclcod4f_77(s, ctx)), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_78(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 391, 457>>, naming |-> [naming |-> "static", sfi |-> Units7, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_80(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_81(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_80(l1.s, ctx, Str(Units7))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units75 == <<4588, 55407, 41, 6>>
Calljclcod4f_85(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units75, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units40)>>), Units53)
Memberjclcod4f_86(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_85(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units76 == <<4588, 55407, 41, 27>>
Calljclcod4f_87(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_86(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units76, Val(c).f, Val(c).this, Argumentsjclcod4f_73(c.s, ctx))
Units77 == <<4588, 55407, 42, 3>>
Calljclcod4f_88(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units77, Val(c), Undefined, Ok(c.s, <<>>), Units6)
Statementsjclcod4f_89(s, ctx) ==
  LET q1 == StatementResult(GetValueThen(Calljclcod4f_87(s, ctx)), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_88(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 458, 524>>, naming |-> [naming |-> "static", sfi |-> Units8, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_90(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_91(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_90(l1.s, ctx, Str(Units8))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units78 == <<4588, 55407, 46, 6>>
Calljclcod4f_93(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units78, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units41)>>), Units53)
Memberjclcod4f_94(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_93(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units79 == <<4588, 55407, 46, 27>>
Calljclcod4f_95(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_94(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units79, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units39), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>))
Units80 == <<4588, 55407, 47, 3>>
Calljclcod4f_96(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units80, Val(c), Undefined, Ok(c.s, <<>>), Units6)
Statementsjclcod4f_97(s, ctx) ==
  LET q1 == StatementResult(GetValueThen(Calljclcod4f_95(s, ctx)), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_96(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_9 == [id |-> CodeBasejclcod4f + 9, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 525, 590>>, naming |-> [naming |-> "static", sfi |-> Units9, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_98(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_9, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_99(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_98(l1.s, ctx, Str(Units9))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units81 == <<4588, 55407, 51, 6>>
Calljclcod4f_101(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units81, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units40)>>), Units53)
Memberjclcod4f_102(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_101(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units82 == <<4588, 55407, 51, 27>>
Calljclcod4f_103(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_102(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units82, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units39), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>))
Units83 == <<4588, 55407, 52, 3>>
Calljclcod4f_104(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units83, Val(c), Undefined, Ok(c.s, <<>>), Units6)
Statementsjclcod4f_105(s, ctx) ==
  LET q1 == StatementResult(GetValueThen(Calljclcod4f_103(s, ctx)), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_104(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_10 == [id |-> CodeBasejclcod4f + 10, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 591, 656>>, naming |-> [naming |-> "static", sfi |-> Units10, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_106(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_10, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_107(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_106(l1.s, ctx, Str(Units10))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_108(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Conditionaljclcod4f_109(s, ctx) ==
  LET r == Binaryjclcod4f_108(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))
Binaryjclcod4f_110(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Conditionaljclcod4f_109(r.s, ctx))
CodeRecordjclcod4f_11 == [id |-> CodeBasejclcod4f + 11, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 657, 703>>, naming |-> [naming |-> "static", sfi |-> Units11, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_111(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_11, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_112(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units11, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_111(l1.s, ctx, Str(Units11))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_5(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_5([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_6([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_79(i.s, i.ctx)
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_89(i.s, i.ctx)
Codejclcod4f_9(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_97(i.s, i.ctx)
Codejclcod4f_10(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_105(i.s, i.ctx)
Codejclcod4f_11(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_110(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 97, 112, 101, 110, 70, 105, 114, 115, 116, 69, 100, 103, 101>>, converted, {})
cheapenFirstEdge == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 97, 112, 101, 110, 83, 101, 99, 111, 110, 100, 69, 100, 103, 101>>, converted, {})
cheapenSecondEdge == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 115, 101, 116, 70, 105, 114, 115, 116, 69, 100, 103, 101>>, converted, {})
resetFirstEdge == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 115, 101, 116, 83, 101, 99, 111, 110, 100, 69, 100, 103, 101>>, converted, {})
resetSecondEdge == heap' \in ApplyTo(Step4, <<heap>>)
Check5(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<110, 101, 103, 97, 116, 105, 118, 101, 67, 121, 99, 108, 101, 73, 115, 82, 101, 112, 111, 114, 116, 101, 100>>, converted.args)
negativeCycleIsReported == ApplyTo(Check5, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ cheapenFirstEdge
        \/ cheapenSecondEdge
        \/ resetFirstEdge
        \/ resetSecondEdge
Spec == /\ Init
        /\ [][Next]_vars
====
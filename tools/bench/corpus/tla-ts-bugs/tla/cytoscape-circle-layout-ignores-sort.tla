---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units76 == StringUnits("min")
Units86 == StringUnits("max")
Units59 == StringUnits("name")
Units37 == StringUnits("0")
Units38 == StringUnits("1")
Units50 == StringUnits("w")
Units39 == StringUnits("2")
Units81 == StringUnits("position")
Units83 == StringUnits("x")
Units48 == StringUnits("x1")
Units49 == StringUnits("y1")
Units51 == StringUnits("h")
Units32 == StringUnits("a")
Units35 == StringUnits("b")
Units36 == StringUnits("c")
Units3 == StringUnits("cy")
Units78 == StringUnits("ele")
Units31 == StringUnits("id")
Units70 == StringUnits("node")
Units73 == StringUnits("nodes")
Units34 == StringUnits("data")
Units41 == StringUnits("elements")
Units65 == StringUnits("layout")
Units63 == StringUnits("radius")
Units64 == StringUnits("startAngle")
Units60 == StringUnits("circle")
Units12 == StringUnits("console")
Units62 == StringUnits("boundingBox")
Units68 == StringUnits("run")
Units2 == StringUnits("cytoscape")
Units58 == StringUnits("sort")
Units33 == StringUnits("weight")
Units4 == StringUnits("steps")
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units44 == StringUnits("getElementById")
Memberjclcod4f_37(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units44), TRUE, Empty))
Units46 == StringUnits("cy.getElementById")
Units61 == StringUnits("fit")
Units40 == StringUnits("headless")
Units52 == StringUnits("first")
Units84 == StringUnits("node.position")
Memberjclcod4f_50(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units65), TRUE, Empty))
Units67 == StringUnits("cy.layout")
Memberjclcod4f_54(s, ctx) ==
  LET r == LocalValue(s, 1, Units70) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units34), TRUE, Empty))
Units72 == StringUnits("node.data")
Memberjclcod4f_66(s, ctx) ==
  LET r == LocalValue(s, 1, Units70) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units81), TRUE, Empty))
Units1 == StringUnits("hostConsole")
Units5 == StringUnits("lightest")
Units6 == StringUnits("firstOnCircle")
Units7 == StringUnits("layOut")
Units8 == StringUnits("makeAHeaviest")
Units9 == StringUnits("makeBHeaviest")
Units10 == StringUnits("makeCHeaviest")
Units11 == StringUnits("lightestNodeIsFirst")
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
  ELSE PropertyValue(r.s, Val(r), Str(Units114), pos)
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
  LET p2 == CreateDataThen(Val(o), Str(Units33), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units34), Objectjclcod4f_19(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_21(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units31), Ok(o.s, Str(Units35))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units33), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Objectjclcod4f_22(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units34), Objectjclcod4f_21(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_23(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units31), Ok(o.s, Str(Units36))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units33), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Objectjclcod4f_24(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units34), Objectjclcod4f_23(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Arrayjclcod4f_25(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units37), Objectjclcod4f_20(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units38), Objectjclcod4f_22(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units39), Objectjclcod4f_24(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Objectjclcod4f_26(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units40), Ok(o.s, True)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units41), Arrayjclcod4f_25(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == Objectjclcod4f_26(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units42 == <<4588, 55407, 11, 12>>
Calljclcod4f_28(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units42, Val(c), Undefined, Argumentsjclcod4f_27(c.s, ctx), Units2)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_28(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(Units35))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(Units35))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_34(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", IdentifierValue(r.s, ctx.lex, Units4, TRUE, <<>>))
Argumentsjclcod4f_35(s, ctx) ==
  LET a2 == Binaryjclcod4f_34(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units33), Val(a2)>>)
Units43 == StringUnits("heaviest")
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units43) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units45 == <<4588, 55407, 25, 6>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units45, Val(c).f, Val(c).this, Argumentsjclcod4f_36(c.s, ctx), Units46)
Memberjclcod4f_39(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_38(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units34), TRUE, Empty))
Units47 == <<4588, 55407, 25, 31>>
Calljclcod4f_40(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_39(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units47, Val(c).f, Val(c).this, Argumentsjclcod4f_35(c.s, ctx))
Objectjclcod4f_41(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units48), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units49), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units50), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 200, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units51), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 200, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Memberjclcod4f_42(s, ctx) ==
  LET r == LocalValue(s, 1, Units52) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units34), TRUE, Empty))
Units53 == <<4588, 55407, 32, 36>>
Units54 == StringUnits("first.data")
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_42(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units53, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units33)>>), Units54)
Units55 == StringUnits("second")
Memberjclcod4f_44(s, ctx) ==
  LET r == LocalValue(s, 2, Units55) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units34), TRUE, Empty))
Units56 == <<4588, 55407, 32, 60>>
Units57 == StringUnits("second.data")
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units56, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units33)>>), Units57)
Binaryjclcod4f_46(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_43(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "-", GetValueThen(Calljclcod4f_45(r.s, ctx)))
Bodyjclcod4f_6(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_46(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 306, 368>>, naming |-> [naming |-> "static", sfi |-> Units58, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Objectjclcod4f_48(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units59), Ok(o.s, Str(Units60))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units61), Ok(p1.s, False)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units62), Objectjclcod4f_41(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units63), Ok(p3.s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units64), Ok(p4.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p5) THEN p5 ELSE
  LET p6 == CreateDataThen(Val(o), Str(Units58), Arrowjclcod4f_47(p5.s, ctx, Str(Units58))) IN IF IsAbrupt(p6) THEN p6 ELSE
  Ok(p6.s, Val(o))
Argumentsjclcod4f_49(s, ctx) ==
  LET a1 == Objectjclcod4f_48(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units66 == <<4588, 55407, 26, 6>>
Calljclcod4f_51(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_50(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units66, Val(c).f, Val(c).this, Argumentsjclcod4f_49(c.s, ctx), Units67)
Memberjclcod4f_52(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_51(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units68), TRUE, Empty))
Units69 == <<4588, 55407, 33, 6>>
Calljclcod4f_53(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_52(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units69, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Units71 == <<4588, 55407, 34, 44>>
Calljclcod4f_55(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_54(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units71, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units33)>>), Units72)
Bodyjclcod4f_7(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_55(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 411, 439>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_56(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_57(s, ctx) ==
  LET a1 == Arrowjclcod4f_56(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_58(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units73), TRUE, Empty))
Units74 == <<4588, 55407, 34, 17>>
Units75 == StringUnits("cy.nodes")
Calljclcod4f_59(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_58(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units74, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units75)
Memberjclcod4f_60(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_59(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units76), TRUE, Empty))
Units77 == <<4588, 55407, 34, 25>>
Calljclcod4f_61(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_60(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units77, Val(c).f, Val(c).this, Argumentsjclcod4f_57(c.s, ctx))
MemberValuejclcod4f_62(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_61(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units78), pos)
Units79 == <<4588, 55407, 34, 60>>
Memberjclcod4f_63(s, ctx) ==
  LET r == MemberValuejclcod4f_62(s, ctx, Units79) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units31), TRUE, Empty))
Units80 == <<4588, 55407, 34, 64>>
Calljclcod4f_64(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_63(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units80, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_65(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_64(t.s, ctx)))
Units82 == <<4588, 55407, 35, 49>>
Calljclcod4f_67(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_66(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units82, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units83)>>), Units84)
Bodyjclcod4f_8(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_67(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 485, 512>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_68(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_69(s, ctx) ==
  LET a1 == Arrowjclcod4f_68(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units85 == <<4588, 55407, 35, 22>>
Calljclcod4f_71(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_58(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units85, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units75)
Memberjclcod4f_72(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_71(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units86), TRUE, Empty))
Units87 == <<4588, 55407, 35, 30>>
Calljclcod4f_73(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_72(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units87, Val(c).f, Val(c).this, Argumentsjclcod4f_69(c.s, ctx))
MemberValuejclcod4f_74(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_73(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units78), pos)
Units88 == <<4588, 55407, 35, 64>>
Memberjclcod4f_75(s, ctx) ==
  LET r == MemberValuejclcod4f_74(s, ctx, Units88) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units31), TRUE, Empty))
Units89 == <<4588, 55407, 35, 68>>
Calljclcod4f_76(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_75(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units89, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_77(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_76(t.s, ctx)))
Statementsjclcod4f_78(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_33(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_40(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_53(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_65(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_77(q4.s, ctx), Val(q4))
Bodyjclcod4f_5(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_78(s, bodyCtx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 64, 525>>, naming |-> [naming |-> "static", sfi |-> Units7, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_79(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_80(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_79(l1.s, ctx, Str(Units7))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_81(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">=", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Ifjclcod4f_82(s, ctx) ==
  LET r == Binaryjclcod4f_81(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Abrupt(r.s, Completion("return", Undefined, Empty))) ELSE Ok(r.s, Undefined)
Units90 == <<4588, 55407, 40, 3>>
Calljclcod4f_83(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units90, Val(c), Undefined, Ok(c.s, <<Str(Units32)>>), Units7)
Statementsjclcod4f_84(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_82(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_83(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_9 == [id |-> CodeBasejclcod4f + 9, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 526, 575>>, naming |-> [naming |-> "static", sfi |-> Units8, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_85(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_9, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_86(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_85(l1.s, ctx, Str(Units8))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units91 == <<4588, 55407, 45, 3>>
Calljclcod4f_89(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units91, Val(c), Undefined, Ok(c.s, <<Str(Units35)>>), Units7)
Statementsjclcod4f_90(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_82(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_89(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_10 == [id |-> CodeBasejclcod4f + 10, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 576, 625>>, naming |-> [naming |-> "static", sfi |-> Units9, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_91(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_10, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_92(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_91(l1.s, ctx, Str(Units9))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units92 == <<4588, 55407, 50, 3>>
Calljclcod4f_95(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units92, Val(c), Undefined, Ok(c.s, <<Str(Units36)>>), Units7)
Statementsjclcod4f_96(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_82(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(GetValueThen(Calljclcod4f_95(q1.s, ctx)), Val(q1))
CodeRecordjclcod4f_11 == [id |-> CodeBasejclcod4f + 11, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 626, 675>>, naming |-> [naming |-> "static", sfi |-> Units10, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_97(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_11, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_98(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units10, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_97(l1.s, ctx, Str(Units10))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_99(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units5, TRUE, <<>>))
CodeRecordjclcod4f_12 == [id |-> CodeBasejclcod4f + 12, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 676, 707>>, naming |-> [naming |-> "static", sfi |-> Units11, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_100(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_12, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_101(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units11, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_100(l1.s, ctx, Str(Units11))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_5(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_5([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_6([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_7(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_7([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_8(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_8([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_9(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_84(i.s, i.ctx)
Codejclcod4f_10(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_90(i.s, i.ctx)
Codejclcod4f_11(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_96(i.s, i.ctx)
Codejclcod4f_12(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_99(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 97, 107, 101, 65, 72, 101, 97, 118, 105, 101, 115, 116>>, converted, {})
makeAHeaviest == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 97, 107, 101, 66, 72, 101, 97, 118, 105, 101, 115, 116>>, converted, {})
makeBHeaviest == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 97, 107, 101, 67, 72, 101, 97, 118, 105, 101, 115, 116>>, converted, {})
makeCHeaviest == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 105, 103, 104, 116, 101, 115, 116, 78, 111, 100, 101, 73, 115, 70, 105, 114, 115, 116>>, converted.args)
lightestNodeIsFirst == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ makeAHeaviest
        \/ makeBHeaviest
        \/ makeCHeaviest
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 2723
Units72 == StringUnits("String")
Units121 == StringUnits("length")
Member3apg5vfi_123(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units21, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units148), TRUE, Empty))
Units150 == StringUnits("Array.isArray")
Units323 == StringUnits("target")
Units333 == StringUnits("0")
Units334 == StringUnits("1")
Units386 == StringUnits("2")
Units387 == StringUnits("3")
Units691 == StringUnits("result")
Units1538 == StringUnits("a")
Units1539 == StringUnits("b")
Units1703 == StringUnits("c")
Units1764 == StringUnits("cy")
Units1781 == StringUnits("id")
Units1875 == StringUnits("data")
Units1904 == StringUnits("source")
Argumentsnve86xys_1091(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units1990) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1996 == StringUnits("elements")
Membernve86xys_1112(s, ctx) ==
  LET r == LocalValue(s, 3, Units1764) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2001), TRUE, Empty))
Units2003 == StringUnits("cy.$")
Units3407 == StringUnits("console")
Units3494 == StringUnits("output")
Units4722 == StringUnits("cytoscape")
Units8041 == StringUnits("components")
Units8799 == StringUnits("bc")
Units11558 == StringUnits("headless")
Units13558 == StringUnits("componentsOf")
Units16382 == StringUnits("cy.elements")
Units27609 == StringUnits("tested")
Units27610 == StringUnits("expected")
Units27611 == StringUnits("measure")
Units27612 == StringUnits("selectNodeAndEdge")
Units27613 == StringUnits("selectTwoNodes")
Units27614 == StringUnits("selectIncompleteEdge")
Units27615 == StringUnits("returnsExpectedComponents")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3494, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), IdentifierValue(l1.s, ctx.lex, Units3407, TRUE, <<>>)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units27621 == StringUnits("./module.js")
ImportCalljclcod4f_11(s, ctx) ==
  LET r == Ok(s, Str(Units27621)) IN IF IsAbrupt(r) THEN r ELSE LET o == Ok(r.s, Undefined) IN IF IsAbrupt(o) THEN o ELSE HostImportCall(o.s, 300734575, Val(r), Val(o))
Awaitjclcod4f_12(s, ctx) == AwaitThen(GetValueThen(ImportCalljclcod4f_11(s, ctx)))
Resume18(pos, r) ==
  IF IsAbrupt(r)
  THEN r
  ELSE PropertyValue(r.s, Val(r), Str(Units776), pos)
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == Awaitjclcod4f_12(s, ctx)
  IN  IF IsSuspended(r) THEN Pass(r, "Code", <<18, pos>>) ELSE Resume18(pos, r)
Units27622 == <<4588, 55407, 7, 49>>
Resume20(l1, susp20) == InitializeReferencedThen(Val(l1), susp20)
Units27623 == <<19>>
Resume19(d1) == IF IsAbrupt(d1) THEN d1 ELSE Ok(d1.s, Empty)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4722, TRUE)
  IN
  IF IsAbrupt(l1)
  THEN l1
  ELSE
  LET d1 ==
        LET susp20 == MemberValuejclcod4f_13(l1.s, ctx, Units27622)
        IN
        IF IsSuspended(susp20)
        THEN Pass(susp20, "Code", <<20, l1>>)
        ELSE Resume20(l1, susp20)
  IN  IF IsSuspended(d1) THEN Pass(d1, "Code", Units27623) ELSE Resume19(d1)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27609, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units691, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27610, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1781), Ok(o.s, Str(Units1538))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_21(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1875), Objectjclcod4f_20(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_22(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1781), Ok(o.s, Str(Units1539))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_23(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1875), Objectjclcod4f_22(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_24(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1781), Ok(o.s, Str(Units1703))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_25(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1875), Objectjclcod4f_24(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_26(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1781), Ok(o.s, Str(Units8799))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units1904), Ok(p1.s, Str(Units1539))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units323), Ok(p2.s, Str(Units1703))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Objectjclcod4f_27(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1875), Objectjclcod4f_26(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Arrayjclcod4f_28(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units333), Objectjclcod4f_21(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units334), Objectjclcod4f_23(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units386), Objectjclcod4f_25(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units387), Objectjclcod4f_27(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Objectjclcod4f_29(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units11558), Ok(o.s, True)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units1996), Arrayjclcod4f_28(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == Objectjclcod4f_29(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units27624 == <<4588, 55407, 15, 14>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4722, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27624, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units4722)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units1764, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_31(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units27609, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units27625 == <<4588, 55407, 22, 31>>
Units27626 == StringUnits("#b, #bc")
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1112(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27625, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units27626)>>), Units2003)
Memberjclcod4f_36(s, ctx) ==
  LET r == LocalValue(s, 3, Units1764) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1996), TRUE, Empty))
Units27627 == <<4588, 55407, 22, 49>>
Calljclcod4f_37(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_36(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27627, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units16382)
Units27628 == StringUnits("filtered")
Conditionaljclcod4f_38(s, ctx) ==
  LET r == LocalValue(s, 2, Units27628) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_35(r.s, ctx)) ELSE GetValueThen(Calljclcod4f_37(r.s, ctx))
Units27629 == StringUnits("scope")
Declarejclcod4f_39(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units27629, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_38(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units27630 == <<4588, 55407, 23, 44>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1112(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27630, Val(c).f, Val(c).this, Argumentsnve86xys_1091(c.s, ctx), Units2003)
Argumentsjclcod4f_43(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_42(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_44(s, ctx) ==
  LET r == LocalValue(s, 4, Units27629) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units13558), TRUE, Empty))
Units27631 == <<4588, 55407, 23, 28>>
Units27632 == StringUnits("scope.componentsOf")
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27631, Val(c).f, Val(c).this, Argumentsjclcod4f_43(c.s, ctx), Units27632)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units8041, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_45(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_47(s, ctx) ==
  LET a1 == LocalValue(s, 5, Units8041) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units27633 == <<4588, 55407, 24, 18>>
Calljclcod4f_49(s, ctx) ==
  LET c == CalleeThen(Member3apg5vfi_123(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27633, Val(c).f, Val(c).this, Argumentsjclcod4f_47(c.s, ctx), Units150)
MemberValuejclcod4f_50(s, ctx, pos) ==
  LET r == LocalValue(s, 5, Units8041) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units121), pos)
Units27634 == <<4588, 55407, 24, 58>>
Argumentsjclcod4f_51(s, ctx) ==
  LET a1 == MemberValuejclcod4f_50(s, ctx, Units27634) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units27635 == <<4588, 55407, 24, 40>>
Calljclcod4f_52(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units72, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27635, Val(c), Undefined, Argumentsjclcod4f_51(c.s, ctx), Units72)
Units27636 == StringUnits("not an array")
Conditionaljclcod4f_53(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_49(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_52(r.s, ctx)) ELSE Ok(r.s, Str(Units27636))
Assignjclcod4f_54(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units691, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_53(t.s, ctx))
Conditionaljclcod4f_55(s, ctx) ==
  LET r == LocalValue(s, 2, Units27628) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units333)) ELSE Ok(r.s, Str(Units386))
Assignjclcod4f_56(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units27610, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_55(t.s, ctx))
Statementsjclcod4f_57(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_32(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_33(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_39(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_46(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_54(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_56(q5.s, ctx), Val(q5))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_57(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 474>>, naming |-> [naming |-> "static", sfi |-> Units27611, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_58(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_59(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27611, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_58(l1.s, ctx, Str(Units27611))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units27637 == <<4588, 55407, 28, 40>>
Units27638 == StringUnits("#a, #bc")
Calljclcod4f_60(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units27611, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27637, Val(c), Undefined, Ok(c.s, <<Str(Units27638), False>>), Units27611)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 475, 505>>, naming |-> [naming |-> "static", sfi |-> Units27612, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_61(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_62(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27612, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_61(l1.s, ctx, Str(Units27612))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units27639 == <<4588, 55407, 29, 37>>
Units27640 == StringUnits("#a, #b")
Calljclcod4f_63(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units27611, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27639, Val(c), Undefined, Ok(c.s, <<Str(Units27640), False>>), Units27611)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 506, 535>>, naming |-> [naming |-> "static", sfi |-> Units27613, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_64(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_65(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27613, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_64(l1.s, ctx, Str(Units27613))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units27641 == <<4588, 55407, 30, 43>>
Calljclcod4f_66(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units27611, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27641, Val(c), Undefined, Ok(c.s, <<Str(<<35, 98, 99>>), True>>), Units27611)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 536, 561>>, naming |-> [naming |-> "static", sfi |-> Units27614, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_67(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_68(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27614, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_67(l1.s, ctx, Str(Units27614))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_69(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units27609, TRUE, <<>>))
Binaryjclcod4f_70(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units691, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units27610, TRUE, <<>>))
Logicaljclcod4f_71(s, ctx) ==
  LET r == Unaryjclcod4f_69(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_70(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 562, 597>>, naming |-> [naming |-> "static", sfi |-> Units27615, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_72(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_73(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units27615, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_72(l1.s, ctx, Str(Units27615))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_60(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_63(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_66(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_71(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 101, 108, 101, 99, 116, 78, 111, 100, 101, 65, 110, 100, 69, 100, 103, 101>>, converted, {}, a, "selectNodeAndEdge throws: ", ", at model.ts:28")
selectNodeAndEdge == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 101, 108, 101, 99, 116, 84, 119, 111, 78, 111, 100, 101, 115>>, converted, {}, a, "selectTwoNodes throws: ", ", at model.ts:29")
selectTwoNodes == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 101, 108, 101, 99, 116, 73, 110, 99, 111, 109, 112, 108, 101, 116, 101, 69, 100, 103, 101>>, converted, {}, a, "selectIncompleteEdge throws: ", ", at model.ts:30")
selectIncompleteEdge == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 116, 117, 114, 110, 115, 69, 120, 112, 101, 99, 116, 101, 100, 67, 111, 109, 112, 111, 110, 101, 110, 116, 115>>, converted.args)
returnsExpectedComponents == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ selectNodeAndEdge
        \/ selectTwoNodes
        \/ selectIncompleteEdge
Spec == /\ Init
        /\ [][Next]_vars
====
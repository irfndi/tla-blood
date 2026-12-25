---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 2770
Units119 == StringUnits("list")
Units121 == StringUnits("length")
Units323 == StringUnits("target")
Units333 == StringUnits("0")
Units334 == StringUnits("1")
Units386 == StringUnits("2")
Units387 == StringUnits("3")
Units1695 == StringUnits("g")
Units2182 == StringUnits("a")
Units2183 == StringUnits("b")
Units2405 == StringUnits("cy")
Units2422 == StringUnits("id")
Units2435 == StringUnits("children")
Units2450 == StringUnits("parent")
Units2516 == StringUnits("data")
Units2545 == StringUnits("source")
Argumentsnve86xys_1091(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units2631) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2637 == StringUnits("elements")
Units2644 == StringUnits("cy.$")
Units4044 == StringUnits("console")
Units5354 == StringUnits("cytoscape")
Units6357 == StringUnits("ab")
Units8348 == StringUnits("steps")
Membernve86xys_24945(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2405, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2642), TRUE, Empty))
Membernve86xys_29189(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2405, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units9375), TRUE, Empty))
Units9377 == StringUnits("cy.getElementById")
Units12154 == StringUnits("headless")
Units14285 == StringUnits("move")
Argumentsnve86xys_53492(s, ctx) ==
  LET a1 == Objectnve86xys_53491(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units28199 == StringUnits("hostConsole")
Units28200 == StringUnits("childrenInGroup")
Units28201 == StringUnits("childrenListed")
Units28202 == StringUnits("putAInGroup")
Units28203 == StringUnits("putBInGroup")
Units28204 == StringUnits("takeAOut")
Units28205 == StringUnits("takeBOut")
Units28206 == StringUnits("putAInGroupByNode")
Units28207 == StringUnits("childSelectorListsChildren")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units28199, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), IdentifierValue(l1.s, ctx.lex, Units4044, TRUE, <<>>)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units28212 == StringUnits("./module.js")
ImportCalljclcod4f_15(s, ctx) ==
  LET r == Ok(s, Str(Units28212)) IN IF IsAbrupt(r) THEN r ELSE LET o == Ok(r.s, Undefined) IN IF IsAbrupt(o) THEN o ELSE HostImportCall(o.s, 300734575, Val(r), Val(o))
Awaitjclcod4f_16(s, ctx) == AwaitThen(GetValueThen(ImportCalljclcod4f_15(s, ctx)))
Resume18(pos, r) ==
  IF IsAbrupt(r)
  THEN r
  ELSE PropertyValue(r.s, Val(r), Str(Units776), pos)
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == Awaitjclcod4f_16(s, ctx)
  IN  IF IsSuspended(r) THEN Pass(r, "Code", <<18, pos>>) ELSE Resume18(pos, r)
Units28213 == <<4588, 55407, 9, 49>>
Resume20(l1, susp20) == InitializeReferencedThen(Val(l1), susp20)
Units28214 == <<19>>
Resume19(d1) == IF IsAbrupt(d1) THEN d1 ELSE Ok(d1.s, Empty)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5354, TRUE)
  IN
  IF IsAbrupt(l1)
  THEN l1
  ELSE
  LET d1 ==
        LET susp20 == MemberValuejclcod4f_17(l1.s, ctx, Units28213)
        IN
        IF IsSuspended(susp20)
        THEN Pass(susp20, "Code", <<20, l1>>)
        ELSE Resume20(l1, susp20)
  IN  IF IsSuspended(d1) THEN Pass(d1, "Code", Units28214) ELSE Resume19(d1)
Objectjclcod4f_19(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2422), Ok(o.s, Str(Units1695))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2516), Objectjclcod4f_19(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_21(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2422), Ok(o.s, Str(Units2182))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_22(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2516), Objectjclcod4f_21(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_23(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2422), Ok(o.s, Str(Units2183))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_24(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2516), Objectjclcod4f_23(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_25(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2422), Ok(o.s, Str(Units6357))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units2545), Ok(p1.s, Str(Units2182))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units323), Ok(p2.s, Str(Units2183))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Objectjclcod4f_26(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2516), Objectjclcod4f_25(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Arrayjclcod4f_27(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units333), Objectjclcod4f_20(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units334), Objectjclcod4f_22(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units386), Objectjclcod4f_24(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units387), Objectjclcod4f_26(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Objectjclcod4f_28(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units12154), Ok(o.s, True)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units2637), Arrayjclcod4f_27(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == Objectjclcod4f_28(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units28215 == <<4588, 55407, 11, 12>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5354, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28215, Val(c), Undefined, Argumentsjclcod4f_29(c.s, ctx), Units5354)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2405, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_30(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units28200, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units28201, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8348, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE LET old == GetValue(t.s, Val(t)) IN IF IsAbrupt(old) THEN old ELSE CompoundThen(Val(t), Val(old), "+", Ok(old.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units28216 == <<4588, 55407, 26, 24>>
Calljclcod4f_37(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_29189(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28216, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1695)>>), Units9377)
Memberjclcod4f_38(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_37(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2435), TRUE, Empty))
Units28217 == <<4588, 55407, 26, 44>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units28217, Val(c).f, Val(c).this, Ok(c.s, <<>>))
MemberValuejclcod4f_40(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units121), pos)
Units28218 == <<4588, 55407, 26, 55>>
Assignjclcod4f_41(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units28200, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_40(t.s, ctx, Units28218))
Units28219 == <<4588, 55407, 27, 23>>
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_24945(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28219, Val(c).f, Val(c).this, Argumentsnve86xys_1091(c.s, ctx), Units2644)
MemberValuejclcod4f_45(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_44(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units121), pos)
Units28220 == <<4588, 55407, 27, 35>>
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units28201, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_45(t.s, ctx, Units28220))
Statementsjclcod4f_47(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_35(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_41(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_46(q2.s, ctx), Val(q2))
Bodyjclcod4f_5(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_47(s, bodyCtx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 64, 206>>, naming |-> [naming |-> "static", sfi |-> Units119, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units119, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units119))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_50(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units8348, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), ">=", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Ifjclcod4f_51(s, ctx) ==
  LET r == Binaryjclcod4f_50(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Abrupt(r.s, Completion("return", Undefined, Empty))) ELSE Ok(r.s, Undefined)
Objectjclcod4f_52(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2450), Ok(o.s, Str(Units1695))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_53(s, ctx) ==
  LET a1 == Objectjclcod4f_52(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units28221 == <<4588, 55407, 32, 6>>
Calljclcod4f_55(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_29189(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28221, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2182)>>), Units9377)
Memberjclcod4f_56(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_55(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units14285), TRUE, Empty))
Units28222 == <<4588, 55407, 32, 26>>
Calljclcod4f_57(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_56(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units28222, Val(c).f, Val(c).this, Argumentsjclcod4f_53(c.s, ctx))
Units28223 == <<4588, 55407, 33, 3>>
Units28224 == StringUnits("[^collapsed] > node")
Calljclcod4f_58(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units119, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28223, Val(c), Undefined, Ok(c.s, <<Str(Units28224)>>), Units119)
Statementsjclcod4f_59(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_51(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_57(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_58(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_6 == [id |-> CodeBasejclcod4f + 6, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 207, 320>>, naming |-> [naming |-> "static", sfi |-> Units28202, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_60(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_6, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_61(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units28202, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_60(l1.s, ctx, Str(Units28202))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units28225 == <<4588, 55407, 38, 6>>
Calljclcod4f_67(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_29189(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28225, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2183)>>), Units9377)
Memberjclcod4f_68(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_67(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units14285), TRUE, Empty))
Units28226 == <<4588, 55407, 38, 26>>
Calljclcod4f_69(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_68(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units28226, Val(c).f, Val(c).this, Argumentsjclcod4f_53(c.s, ctx))
Units28227 == <<4588, 55407, 39, 3>>
Calljclcod4f_70(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units119, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28227, Val(c), Undefined, Ok(c.s, <<Str(Units28224)>>), Units119)
Statementsjclcod4f_71(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_51(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_69(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_70(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_7 == [id |-> CodeBasejclcod4f + 7, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 321, 434>>, naming |-> [naming |-> "static", sfi |-> Units28203, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_72(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_7, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_73(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units28203, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_72(l1.s, ctx, Str(Units28203))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units28228 == <<4588, 55407, 44, 6>>
Calljclcod4f_79(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_29189(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28228, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2182)>>), Units9377)
Memberjclcod4f_80(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_79(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units14285), TRUE, Empty))
Units28229 == <<4588, 55407, 44, 26>>
Calljclcod4f_81(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_80(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units28229, Val(c).f, Val(c).this, Argumentsnve86xys_53492(c.s, ctx))
Units28230 == <<4588, 55407, 45, 3>>
Calljclcod4f_82(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units119, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28230, Val(c), Undefined, Ok(c.s, <<Str(Units28224)>>), Units119)
Statementsjclcod4f_83(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_51(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_81(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_82(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_8 == [id |-> CodeBasejclcod4f + 8, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 435, 549>>, naming |-> [naming |-> "static", sfi |-> Units28204, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_84(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_8, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_85(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units28204, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_84(l1.s, ctx, Str(Units28204))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units28231 == <<4588, 55407, 50, 6>>
Calljclcod4f_91(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_29189(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28231, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2183)>>), Units9377)
Memberjclcod4f_92(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_91(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units14285), TRUE, Empty))
Units28232 == <<4588, 55407, 50, 26>>
Calljclcod4f_93(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_92(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units28232, Val(c).f, Val(c).this, Argumentsnve86xys_53492(c.s, ctx))
Units28233 == <<4588, 55407, 51, 3>>
Calljclcod4f_94(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units119, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28233, Val(c), Undefined, Ok(c.s, <<Str(Units28224)>>), Units119)
Statementsjclcod4f_95(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_51(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_93(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_94(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_9 == [id |-> CodeBasejclcod4f + 9, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 550, 664>>, naming |-> [naming |-> "static", sfi |-> Units28205, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_96(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_9, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_97(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units28205, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_96(l1.s, ctx, Str(Units28205))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units28234 == <<4588, 55407, 56, 6>>
Calljclcod4f_103(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_29189(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28234, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units2182)>>), Units9377)
Memberjclcod4f_104(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_103(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units14285), TRUE, Empty))
Units28235 == <<4588, 55407, 56, 26>>
Calljclcod4f_105(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_104(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units28235, Val(c).f, Val(c).this, Argumentsjclcod4f_53(c.s, ctx))
Units28236 == <<4588, 55407, 57, 3>>
Units28237 == StringUnits("node > node")
Calljclcod4f_106(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units119, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28236, Val(c), Undefined, Ok(c.s, <<Str(Units28237)>>), Units119)
Statementsjclcod4f_107(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_51(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_105(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(GetValueThen(Calljclcod4f_106(q2.s, ctx)), Val(q2))
CodeRecordjclcod4f_10 == [id |-> CodeBasejclcod4f + 10, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 665, 770>>, naming |-> [naming |-> "static", sfi |-> Units28206, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_108(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_10, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_109(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units28206, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_108(l1.s, ctx, Str(Units28206))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_110(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units28201, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units28200, TRUE, <<>>))
CodeRecordjclcod4f_11 == [id |-> CodeBasejclcod4f + 11, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 771, 810>>, naming |-> [naming |-> "static", sfi |-> Units28207, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_111(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_11, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_112(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units28207, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_111(l1.s, ctx, Str(Units28207))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_5(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_5([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_6(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_59(i.s, i.ctx)
Codejclcod4f_7(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_71(i.s, i.ctx)
Codejclcod4f_8(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_83(i.s, i.ctx)
Codejclcod4f_9(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_95(i.s, i.ctx)
Codejclcod4f_10(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_107(i.s, i.ctx)
Codejclcod4f_11(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_110(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 117, 116, 65, 73, 110, 71, 114, 111, 117, 112>>, converted, {}, a, "putAInGroup throws: ", ", at model.ts:30")
putAInGroup == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 117, 116, 66, 73, 110, 71, 114, 111, 117, 112>>, converted, {}, a, "putBInGroup throws: ", ", at model.ts:36")
putBInGroup == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 97, 107, 101, 65, 79, 117, 116>>, converted, {}, a, "takeAOut throws: ", ", at model.ts:42")
takeAOut == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 97, 107, 101, 66, 79, 117, 116>>, converted, {}, a, "takeBOut throws: ", ", at model.ts:48")
takeBOut == heap' \in ApplyTo(Step4, <<heap>>)
Step5(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 117, 116, 65, 73, 110, 71, 114, 111, 117, 112, 66, 121, 78, 111, 100, 101>>, converted, {}, a, "putAInGroupByNode throws: ", ", at model.ts:54")
putAInGroupByNode == heap' \in ApplyTo(Step5, <<heap>>)
Check6(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 104, 105, 108, 100, 83, 101, 108, 101, 99, 116, 111, 114, 76, 105, 115, 116, 115, 67, 104, 105, 108, 100, 114, 101, 110>>, converted.args)
childSelectorListsChildren == ApplyTo(Check6, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ putAInGroup
        \/ putBInGroup
        \/ takeAOut
        \/ takeBOut
        \/ putAInGroupByNode
Spec == /\ Init
        /\ [][Next]_vars
====
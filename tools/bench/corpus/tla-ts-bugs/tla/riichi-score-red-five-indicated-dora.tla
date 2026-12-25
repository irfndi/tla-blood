---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 194
Units2 == StringUnits("openMelds")
Arraynve86xys_4(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units5 == StringUnits("tiles")
Units16 == StringUnits("closedTiles")
Units17 == StringUnits("winningTile")
Units19 == StringUnits("tile")
Units26 == StringUnits("from")
Units99 == StringUnits("doraIndicators")
Units101 == StringUnits("isRiichi")
Units113 == StringUnits("createGameState")
Units134 == StringUnits("dora")
Units162 == StringUnits("handInterpretations")
Units175 == StringUnits("0")
Units276 == StringUnits("5z")
Units320 == StringUnits("result")
Units396 == StringUnits("gameState")
Units789 == StringUnits("west")
Units1601 == StringUnits("calculate")
Units1614 == StringUnits("parseTiles")
Units1630 == StringUnits("4p")
Argumentsjclcod4f_1(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units5) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1631 == <<4588, 55407, 9, 18>>
Calljclcod4f_2(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1614, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1631, Val(c), Undefined, Argumentsjclcod4f_1(c.s, ctx), Units1614)
Objectjclcod4f_4(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units19), Ok(o.s, Str(Units276))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units26), Ok(p1.s, Str(Units789))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Arrayjclcod4f_5(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units175), Ok(a.s, Str(Units1630))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units99), Arrayjclcod4f_5(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units101), Ok(p1.s, True)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Objectjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1632 == <<4588, 55407, 12, 16>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units113, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1632, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units113)
Objectjclcod4f_9(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units16), GetValueThen(Calljclcod4f_2(o.s, ctx))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units2), Arraynve86xys_4(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units17), Objectjclcod4f_4(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units396), GetValueThen(Calljclcod4f_8(p3.s, ctx))) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == Objectjclcod4f_9(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1633 == <<4588, 55407, 8, 10>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1601, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1633, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units1601)
MemberValuejclcod4f_12(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units162), pos)
Units1634 == <<4588, 55407, 13, 6>>
Memberjclcod4f_13(s, ctx) ==
  LET r == MemberValuejclcod4f_12(s, ctx, Units1634) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_14(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units134), pos)
Units1635 == <<4588, 55407, 13, 29>>
Statementsjclcod4f_15(s, ctx) ==
  StatementResult(ReturnValueThen(MemberValuejclcod4f_14(s, ctx, Units1635)), Empty)
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_15(s, bodyCtx)
Units1636 == StringUnits("score")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 266>>, naming |-> [naming |-> "static", sfi |-> Units1636, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_16(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units1636), <<>>), "FunctionDeclaration", f.v), f.v)
Units1637 == StringUnits("tested")
Units1638 == StringUnits("expected")
Units1639 == StringUnits("redFive")
Units1640 == StringUnits("plainFive")
Units1641 == StringUnits("countIndicatedFives")
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1637, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units320, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1638, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1637, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1642 == <<4588, 55407, 18, 12>>
Units1643 == StringUnits("234m340p456s678m5z")
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1636, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1642, Val(c), Undefined, Ok(c.s, <<Str(Units1643)>>), Units1636)
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units320, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_22(t.s, ctx)))
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1638, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Statementsjclcod4f_25(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_21(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_23(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_24(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 267, 348>>, naming |-> [naming |-> "static", sfi |-> Units1639, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_26(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1639, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_26(l1.s, ctx, Str(Units1639))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1644 == <<4588, 55407, 24, 12>>
Units1645 == StringUnits("234m345p456s678m5z")
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1636, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1644, Val(c), Undefined, Ok(c.s, <<Str(Units1645)>>), Units1636)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units320, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_21(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_30(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_24(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 349, 430>>, naming |-> [naming |-> "static", sfi |-> Units1640, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1640, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units1640))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_35(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1637, TRUE, <<>>))
Binaryjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units320, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1638, TRUE, <<>>))
Logicaljclcod4f_37(s, ctx) ==
  LET r == Unaryjclcod4f_35(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_36(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 431, 466>>, naming |-> [naming |-> "static", sfi |-> Units1641, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1641, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units1641))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_25(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_32(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_37(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 100, 70, 105, 118, 101>>, converted, {}, a, "redFive throws: ", ", at model.ts:16")
redFive == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 108, 97, 105, 110, 70, 105, 118, 101>>, converted, {}, a, "plainFive throws: ", ", at model.ts:22")
plainFive == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 111, 117, 110, 116, 73, 110, 100, 105, 99, 97, 116, 101, 100, 70, 105, 118, 101, 115>>, converted.args)
countIndicatedFives == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ redFive
        \/ plainFive
Spec == /\ Init
        /\ [][Next]_vars
====
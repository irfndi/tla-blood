---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Objectjclcod4f_2(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Units5 == StringUnits("expected")
Units28 == StringUnits("createHypot")
Units2 == StringUnits("hypot")
Units1 == StringUnits("typed")
Units16 == StringUnits("abs")
Units18 == StringUnits("addScalar")
Units20 == StringUnits("divideScalar")
Units22 == StringUnits("multiplyScalar")
Units38 == StringUnits("5")
Units24 == StringUnits("sqrt")
Units26 == StringUnits("smaller")
Units27 == StringUnits("isPositive")
Units4 == StringUnits("result")
Units11 == StringUnits("config")
Units33 == StringUnits("String")
Units17 == StringUnits("absNumber")
Units19 == StringUnits("addNumber")
Units23 == StringUnits("multiplyNumber")
Units21 == StringUnits("divideNumber")
Units25 == StringUnits("sqrtNumber")
Units9 == StringUnits("createTyped")
Units14 == StringUnits("createIsPositive")
Units12 == StringUnits("createSmallerNumber")
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1), IdentifierValue(o.s, ctx.lex, Units1, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units11), IdentifierValue(p1.s, ctx.lex, Units11, TRUE, <<>>)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Objectjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3 == StringUnits("tested")
Units6 == StringUnits("smallTriangle")
Units7 == StringUnits("ordinaryTriangle")
Units8 == StringUnits("sameProportions")
Argumentsjclcod4f_3(s, ctx) ==
  LET a1 == Objectjclcod4f_2(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units10 == <<4588, 55407, 8, 15>>
Calljclcod4f_4(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10, Val(c), Undefined, Argumentsjclcod4f_3(c.s, ctx), Units9)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_4(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units13 == <<4588, 55407, 16, 12>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units12, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units13, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units12)
Units15 == <<4588, 55407, 17, 15>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units14, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units15, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units14)
Objectjclcod4f_12(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1), IdentifierValue(o.s, ctx.lex, Units1, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units16), IdentifierValue(p1.s, ctx.lex, Units17, TRUE, <<>>)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units18), IdentifierValue(p2.s, ctx.lex, Units19, TRUE, <<>>)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units20), IdentifierValue(p3.s, ctx.lex, Units21, TRUE, <<>>)) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units22), IdentifierValue(p4.s, ctx.lex, Units23, TRUE, <<>>)) IN IF IsAbrupt(p5) THEN p5 ELSE
  LET p6 == CreateDataThen(Val(o), Str(Units24), IdentifierValue(p5.s, ctx.lex, Units25, TRUE, <<>>)) IN IF IsAbrupt(p6) THEN p6 ELSE
  LET p7 == CreateDataThen(Val(o), Str(Units26), GetValueThen(Calljclcod4f_8(p6.s, ctx))) IN IF IsAbrupt(p7) THEN p7 ELSE
  LET p8 == CreateDataThen(Val(o), Str(Units27), GetValueThen(Calljclcod4f_11(p7.s, ctx))) IN IF IsAbrupt(p8) THEN p8 ELSE
  Ok(p8.s, Val(o))
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == Objectjclcod4f_12(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units29 == <<4588, 55407, 9, 15>>
Calljclcod4f_14(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units28, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units29, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units28)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_14(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units30 == <<4588, 55407, 26, 19>>
Units31 == <<26445, 25540, 30743, 172>>
Units32 == <<8815, 19436, 21170, 57>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units30, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units31, e |-> -104]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units32, e |-> -102])>>), Units2)
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_20(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units34 == <<4588, 55407, 26, 12>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units33, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units34, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units33)
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_22(t.s, ctx)))
Units35 == StringUnits("5e-16")
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units35)))
Statementsjclcod4f_25(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_19(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_23(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_24(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 88>>, naming |-> [naming |-> "static", sfi |-> Units6, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_26(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_26(l1.s, ctx, Str(Units6))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units36 == <<4588, 55407, 32, 19>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units36, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0])>>), Units2)
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_29(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units37 == <<4588, 55407, 32, 12>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units33, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units37, Val(c), Undefined, Argumentsjclcod4f_30(c.s, ctx), Units33)
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_31(t.s, ctx)))
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units38)))
Statementsjclcod4f_34(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_19(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_32(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_33(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 89, 164>>, naming |-> [naming |-> "static", sfi |-> Units7, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_35(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_35(l1.s, ctx, Str(Units7))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_37(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>))
Binaryjclcod4f_38(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units5, TRUE, <<>>))
Logicaljclcod4f_39(s, ctx) ==
  LET r == Unaryjclcod4f_37(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_38(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 165, 200>>, naming |-> [naming |-> "static", sfi |-> Units8, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_40(l1.s, ctx, Str(Units8))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_25(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_34(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_39(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 109, 97, 108, 108, 84, 114, 105, 97, 110, 103, 108, 101>>, converted, {})
smallTriangle == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 114, 100, 105, 110, 97, 114, 121, 84, 114, 105, 97, 110, 103, 108, 101>>, converted, {})
ordinaryTriangle == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 97, 109, 101, 80, 114, 111, 112, 111, 114, 116, 105, 111, 110, 115>>, converted.args)
sameProportions == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ smallTriangle
        \/ ordinaryTriangle
Spec == /\ Init
        /\ [][Next]_vars
====
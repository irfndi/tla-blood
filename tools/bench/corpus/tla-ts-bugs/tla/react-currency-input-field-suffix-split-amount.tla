---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 6
Units3 == StringUnits("formatValue")
Units14 == StringUnits(",")
Units15 == StringUnits("decimalSeparator")
Units24 == StringUnits("value")
Units31 == StringUnits("intlConfig")
Units32 == StringUnits("decimalScale")
Units34 == StringUnits("suffix")
Units48 == StringUnits("locale")
Units49 == StringUnits("currency")
Units123 == StringUnits("tested")
Units124 == StringUnits("result")
Units125 == StringUnits("expected")
Units126 == StringUnits("preserveCents")
Units127 == StringUnits("explicitScale")
Units128 == StringUnits("suffixFollowsCents")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units123, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units124, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units125, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units123, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units129 == StringUnits("de-DE")
Units130 == StringUnits("EUR")
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units48), Ok(o.s, Str(Units129))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units49), Ok(p1.s, Str(Units130))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Units131 == StringUnits("12,00")
Units132 == StringUnits(" EUR")
Objectjclcod4f_7(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units24), Ok(o.s, Str(Units131))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units15), Ok(p1.s, Str(Units14))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units34), Ok(p2.s, Str(Units132))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units31), Objectjclcod4f_6(p3.s, ctx)) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == Objectjclcod4f_7(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units133 == <<4588, 55407, 9, 12>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units133, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units3)
Assignjclcod4f_10(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units124, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_9(t.s, ctx)))
Units134 == StringUnits("12,00 EUR")
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units125, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units134)))
Statementsjclcod4f_12(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_10(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_11(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 185>>, naming |-> [naming |-> "static", sfi |-> Units126, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_13(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units126, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_13(l1.s, ctx, Str(Units126))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_17(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units24), Ok(o.s, Str(Units131))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units15), Ok(p1.s, Str(Units14))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units32), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units34), Ok(p3.s, Str(Units132))) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units31), Objectjclcod4f_6(p4.s, ctx)) IN IF IsAbrupt(p5) THEN p5 ELSE
  Ok(p5.s, Val(o))
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == Objectjclcod4f_17(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units135 == <<4588, 55407, 15, 12>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units135, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units3)
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units124, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_19(t.s, ctx)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_20(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_11(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 186, 387>>, naming |-> [naming |-> "static", sfi |-> Units127, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units127, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_23(l1.s, ctx, Str(Units127))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_25(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units123, TRUE, <<>>))
Binaryjclcod4f_26(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units124, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units125, TRUE, <<>>))
Logicaljclcod4f_27(s, ctx) ==
  LET r == Unaryjclcod4f_25(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_26(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 388, 423>>, naming |-> [naming |-> "static", sfi |-> Units128, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_28(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units128, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_28(l1.s, ctx, Str(Units128))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_12(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_22(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_27(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 114, 101, 115, 101, 114, 118, 101, 67, 101, 110, 116, 115>>, converted, {})
preserveCents == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 120, 112, 108, 105, 99, 105, 116, 83, 99, 97, 108, 101>>, converted, {})
explicitScale == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 117, 102, 102, 105, 120, 70, 111, 108, 108, 111, 119, 115, 67, 101, 110, 116, 115>>, converted.args)
suffixFollowsCents == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ preserveCents
        \/ explicitScale
Spec == /\ Init
        /\ [][Next]_vars
====
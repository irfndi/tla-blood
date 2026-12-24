---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units7 == StringUnits("viVN")
Units10 == StringUnits("dateFormat")
Units14 == StringUnits("dateTimeFormat")
Units16 == StringUnits("HH:mm:ss dd-MM-yyyy")
Units12 == StringUnits("dd-MM-yyyy")
Units8 == StringUnits("Time")
Units1 == StringUnits("tested")
Units2 == StringUnits("result")
Units3 == StringUnits("expected")
Units4 == StringUnits("dateOnly")
Units5 == StringUnits("dateTime")
Units6 == StringUnits("timePatternMatchesMode")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_6(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units8), pos)
Units9 == <<4588, 55407, 9, 17>>
MemberValuejclcod4f_7(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units9) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units10), pos)
Units11 == <<4588, 55407, 9, 22>>
Assignjclcod4f_8(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_7(t.s, ctx, Units11))
Assignjclcod4f_9(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units12)))
Statementsjclcod4f_10(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_8(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_9(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 86>>, naming |-> [naming |-> "static", sfi |-> Units4, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_11(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_11(l1.s, ctx, Str(Units4))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units13 == <<4588, 55407, 15, 17>>
MemberValuejclcod4f_15(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units13) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units14), pos)
Units15 == <<4588, 55407, 15, 22>>
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_15(t.s, ctx, Units15))
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units16)))
Statementsjclcod4f_18(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_16(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_17(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 87, 185>>, naming |-> [naming |-> "static", sfi |-> Units5, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_19(l1.s, ctx, Str(Units5))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_21(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>))
Binaryjclcod4f_22(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3, TRUE, <<>>))
Logicaljclcod4f_23(s, ctx) ==
  LET r == Unaryjclcod4f_21(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_22(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 186, 221>>, naming |-> [naming |-> "static", sfi |-> Units6, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_24(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_24(l1.s, ctx, Str(Units6))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_10(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_18(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_23(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 97, 116, 101, 79, 110, 108, 121>>, converted, {})
dateOnly == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 97, 116, 101, 84, 105, 109, 101>>, converted, {})
dateTime == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<116, 105, 109, 101, 80, 97, 116, 116, 101, 114, 110, 77, 97, 116, 99, 104, 101, 115, 77, 111, 100, 101>>, converted.args)
timePatternMatchesMode == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ dateOnly
        \/ dateTime
Spec == /\ Init
        /\ [][Next]_vars
====
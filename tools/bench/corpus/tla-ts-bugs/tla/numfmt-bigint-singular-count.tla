---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 74
Units1949 == <<1>>
Units3193 == StringUnits("defaultOptions")
Units3130 == StringUnits("prepareFormatterData")
Units3189 == StringUnits("formatValue")
Units3197 == StringUnits("tested")
Units3198 == StringUnits("result")
Units3199 == StringUnits("expected")
Units3200 == StringUnits("bigintCount")
Units3201 == StringUnits("numberCount")
Units3202 == StringUnits("singularLabel")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3197, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3198, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3199, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3197, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units3203 == <<4588, 55407, 11, 28>>
Units3204 == StringUnits("[=1]0\" item\";0\" items\"")
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3130, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3203, Val(c), Undefined, Ok(c.s, <<Str(Units3204), True>>), Units3130)
Argumentsjclcod4f_7(s, ctx) ==
  LET a2 == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == IdentifierValue(a2.s, ctx.lex, Units3193, TRUE, <<>>) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<BigInt([neg |-> FALSE, mag |-> Units1949]), Val(a2), Val(a3)>>)
Units3205 == <<4588, 55407, 11, 12>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3189, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3205, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units3189)
Assignjclcod4f_9(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3198, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_8(t.s, ctx)))
Units3206 == StringUnits("1 item")
Assignjclcod4f_10(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3199, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units3206)))
Statementsjclcod4f_11(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_10(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 147>>, naming |-> [naming |-> "static", sfi |-> Units3200, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_12(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3200, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_12(l1.s, ctx, Str(Units3200))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3207 == <<4588, 55407, 17, 27>>
Calljclcod4f_15(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3130, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3207, Val(c), Undefined, Ok(c.s, <<Str(Units3204), True>>), Units3130)
Argumentsjclcod4f_16(s, ctx) ==
  LET a2 == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == IdentifierValue(a2.s, ctx.lex, Units3193, TRUE, <<>>) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a2), Val(a3)>>)
Units3208 == <<4588, 55407, 17, 12>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3189, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3208, Val(c), Undefined, Argumentsjclcod4f_16(c.s, ctx), Units3189)
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3198, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_17(t.s, ctx)))
Statementsjclcod4f_20(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_18(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_10(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 148, 293>>, naming |-> [naming |-> "static", sfi |-> Units3201, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3201, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_21(l1.s, ctx, Str(Units3201))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_23(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3197, TRUE, <<>>))
Binaryjclcod4f_24(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3198, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3199, TRUE, <<>>))
Logicaljclcod4f_25(s, ctx) ==
  LET r == Unaryjclcod4f_23(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_24(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 294, 329>>, naming |-> [naming |-> "static", sfi |-> Units3202, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_26(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3202, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_26(l1.s, ctx, Str(Units3202))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_11(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_20(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_25(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<98, 105, 103, 105, 110, 116, 67, 111, 117, 110, 116>>, converted, {})
bigintCount == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 117, 109, 98, 101, 114, 67, 111, 117, 110, 116>>, converted, {})
numberCount == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 105, 110, 103, 117, 108, 97, 114, 76, 97, 98, 101, 108>>, converted.args)
singularLabel == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ bigintCount
        \/ numberCount
Spec == /\ Init
        /\ [][Next]_vars
====
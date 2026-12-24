---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 49
Units56 == StringUnits("0")
Units131 == StringUnits("String")
Units357 == StringUnits("1")
Units488 == StringUnits("NaN")
Units494 == StringUnits("dnanmeanpn")
Units510 == StringUnits("tested")
Units511 == StringUnits("result")
Units512 == StringUnits("expected")
Units513 == StringUnits("withMissing")
Units514 == StringUnits("observedOnly")
Units515 == StringUnits("sameObservation")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units510, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units511, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units512, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units510, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units516 == StringUnits("Infinity")
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units56), IdentifierValue(a.s, ctx.lex, Units488, TRUE, <<>>)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units357), IdentifierValue(e1.s, ctx.lex, Units516, TRUE, <<>>)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units517 == StringUnits("Float64Array")
Units518 == <<4588, 55407, 9, 33>>
Newjclcod4f_8(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units517, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units518, Val(r), Argumentsjclcod4f_7(r.s, ctx), Units517)
Argumentsjclcod4f_9(s, ctx) ==
  LET a2 == Newjclcod4f_8(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>)
Units519 == <<4588, 55407, 9, 19>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units494, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units519, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units494)
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units520 == <<4588, 55407, 9, 12>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units131, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units520, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units131)
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units511, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_12(t.s, ctx)))
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units512, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units516)))
Statementsjclcod4f_15(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_13(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_14(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 123>>, naming |-> [naming |-> "static", sfi |-> Units513, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_16(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units513, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_16(l1.s, ctx, Str(Units513))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_19(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units56), IdentifierValue(a.s, ctx.lex, Units516, TRUE, <<>>)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == Arrayjclcod4f_19(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units521 == <<4588, 55407, 15, 33>>
Newjclcod4f_21(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units517, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units521, Val(r), Argumentsjclcod4f_20(r.s, ctx), Units517)
Argumentsjclcod4f_22(s, ctx) ==
  LET a2 == Newjclcod4f_21(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>)
Units522 == <<4588, 55407, 15, 19>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units494, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units522, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units494)
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_23(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units523 == <<4588, 55407, 15, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units131, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units523, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units131)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units511, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_26(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_14(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 124, 241>>, naming |-> [naming |-> "static", sfi |-> Units514, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units514, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units514))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_31(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units510, TRUE, <<>>))
Binaryjclcod4f_32(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units511, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units512, TRUE, <<>>))
Logicaljclcod4f_33(s, ctx) ==
  LET r == Unaryjclcod4f_31(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_32(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 242, 277>>, naming |-> [naming |-> "static", sfi |-> Units515, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units515, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units515))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_15(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_28(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_33(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<119, 105, 116, 104, 77, 105, 115, 115, 105, 110, 103>>, converted, {})
withMissing == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 98, 115, 101, 114, 118, 101, 100, 79, 110, 108, 121>>, converted, {})
observedOnly == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 97, 109, 101, 79, 98, 115, 101, 114, 118, 97, 116, 105, 111, 110>>, converted.args)
sameObservation == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ withMissing
        \/ observedOnly
Spec == /\ Init
        /\ [][Next]_vars
====
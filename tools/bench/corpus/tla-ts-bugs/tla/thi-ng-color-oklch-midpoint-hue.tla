---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 587
Units91 == StringUnits("String")
Arraynve86xys_197(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), Ok(a.s, 0))
Units104 == StringUnits("0")
Units108 == <<1>>
Units354 == StringUnits("mix")
Units428 == <<19661, 6553, 13107, 102>>
Units703 == StringUnits("oklch")
Units2071 == <<13107, 26214, 19660, 153>>
Units2255 == <<13107, 26214, 19660, 89>>
Units3229 == StringUnits("tested")
Units3230 == StringUnits("result")
Units3231 == StringUnits("expected")
Units3232 == StringUnits("crossZero")
Units3233 == StringUnits("sameHue")
Units3234 == StringUnits("midpointHue")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3229, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3230, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3231, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3229, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units3235 == <<4588, 55407, 9, 27>>
Calljclcod4f_7(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units703, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3235, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units2071, e |-> -53]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units428, e |-> -55]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<7>>, e |-> -3])>>), Units703)
Units3236 == <<4588, 55407, 9, 51>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units703, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3236, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units2071, e |-> -53]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units428, e |-> -55]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units108, e |-> -3])>>), Units703)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arraynve86xys_197(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_7(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == GetValueThen(Calljclcod4f_8(a2.s, ctx)) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units108, e |-> -1])>>)
Units3237 == <<4588, 55407, 9, 19>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units354, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3237, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units354)
Memberjclcod4f_11(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3238 == <<4588, 55407, 9, 12>>
Calljclcod4f_13(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units91, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3238, Val(c), Undefined, Argumentsjclcod4f_12(c.s, ctx), Units91)
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3230, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_13(t.s, ctx)))
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3231, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units104)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 128>>, naming |-> [naming |-> "static", sfi |-> Units3232, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_17(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3232, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_17(l1.s, ctx, Str(Units3232))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3239 == <<4588, 55407, 15, 27>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units703, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3239, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units108, e |-> -1]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units428, e |-> -55]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units703)
Units3240 == <<4588, 55407, 15, 47>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units703, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3240, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units2255, e |-> -52]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units428, e |-> -55]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units703)
Argumentsjclcod4f_23(s, ctx) ==
  LET a1 == Arraynve86xys_197(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_21(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == GetValueThen(Calljclcod4f_22(a2.s, ctx)) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units108, e |-> -1])>>)
Units3241 == <<4588, 55407, 15, 19>>
Calljclcod4f_24(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units354, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3241, Val(c), Undefined, Argumentsjclcod4f_23(c.s, ctx), Units354)
Memberjclcod4f_25(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3242 == <<4588, 55407, 15, 12>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units91, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3242, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units91)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3230, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Statementsjclcod4f_30(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_28(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 129, 248>>, naming |-> [naming |-> "static", sfi |-> Units3233, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3233, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_31(l1.s, ctx, Str(Units3233))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_33(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3229, TRUE, <<>>))
Binaryjclcod4f_34(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3230, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units3231, TRUE, <<>>))
Logicaljclcod4f_35(s, ctx) ==
  LET r == Unaryjclcod4f_33(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_34(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 249, 284>>, naming |-> [naming |-> "static", sfi |-> Units3234, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3234, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units3234))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_16(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_30(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_35(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 114, 111, 115, 115, 90, 101, 114, 111>>, converted, {})
crossZero == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 97, 109, 101, 72, 117, 101>>, converted, {})
sameHue == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 105, 100, 112, 111, 105, 110, 116, 72, 117, 101>>, converted.args)
midpointHue == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ crossZero
        \/ sameHue
Spec == /\ Init
        /\ [][Next]_vars
====
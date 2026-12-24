---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 100
Units72 == StringUnits("bezier")
Units78 == StringUnits("result")
Units150 == StringUnits("String")
Units473 == StringUnits("Easing")
Membernve86xys_1074(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units26, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units477), TRUE, Empty))
Units479 == StringUnits("Math.round")
Units940 == StringUnits("tested")
Units941 == StringUnits("expected")
Units942 == StringUnits("beforeMidpoint")
Units943 == StringUnits("midpoint")
Units944 == StringUnits("pixelMatchesCubic")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units940, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units78, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units941, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units940, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Memberjclcod4f_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units473, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units72), TRUE, Empty))
Units945 == <<4588, 55407, 9, 44>>
Units946 == StringUnits("Easing.bezier")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units945, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units946)
Units947 == <<4588, 55407, 9, 62>>
Units948 == <<1835, 12845, 24379, 255>>
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units947, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units948, e |-> -54])>>))
Binaryjclcod4f_9(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1000, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", GetValueThen(Calljclcod4f_8(r.s, ctx)))
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == Binaryjclcod4f_9(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units949 == <<4588, 55407, 9, 24>>
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1074(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units949, Val(c).f, Val(c).this, Argumentsjclcod4f_10(c.s, ctx), Units479)
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units950 == <<4588, 55407, 9, 12>>
Calljclcod4f_14(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units150, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units950, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units150)
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units78, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_14(t.s, ctx)))
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units941, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<52, 50, 53>>)))
Statementsjclcod4f_17(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_15(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_16(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 119>>, naming |-> [naming |-> "static", sfi |-> Units942, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_18(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units942, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_18(l1.s, ctx, Str(Units942))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units951 == <<4588, 55407, 15, 44>>
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units951, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units946)
Units952 == <<4588, 55407, 15, 62>>
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units952, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<1>>, e |-> -1])>>))
Binaryjclcod4f_24(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1000, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", GetValueThen(Calljclcod4f_23(r.s, ctx)))
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == Binaryjclcod4f_24(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units953 == <<4588, 55407, 15, 24>>
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1074(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units953, Val(c).f, Val(c).this, Argumentsjclcod4f_25(c.s, ctx), Units479)
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units954 == <<4588, 55407, 15, 12>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units150, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units954, Val(c), Undefined, Argumentsjclcod4f_28(c.s, ctx), Units150)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units78, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units941, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<53, 48, 48>>)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_30(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_31(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 120, 235>>, naming |-> [naming |-> "static", sfi |-> Units943, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units943, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units943))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_35(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units940, TRUE, <<>>))
Binaryjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units78, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units941, TRUE, <<>>))
Logicaljclcod4f_37(s, ctx) ==
  LET r == Unaryjclcod4f_35(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_36(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 236, 271>>, naming |-> [naming |-> "static", sfi |-> Units944, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units944, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units944))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_17(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_32(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_37(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<98, 101, 102, 111, 114, 101, 77, 105, 100, 112, 111, 105, 110, 116>>, converted, {})
beforeMidpoint == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 105, 100, 112, 111, 105, 110, 116>>, converted, {})
midpoint == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<112, 105, 120, 101, 108, 77, 97, 116, 99, 104, 101, 115, 67, 117, 98, 105, 99>>, converted.args)
pixelMatchesCubic == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ beforeMidpoint
        \/ midpoint
Spec == /\ Init
        /\ [][Next]_vars
====
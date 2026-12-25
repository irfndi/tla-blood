---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 28
Units2 == StringUnits("Big")
Units23 == StringUnits("value")
Units33 == StringUnits("DP")
Units34 == StringUnits("RM")
Units75 == StringUnits("0")
Units207 == StringUnits("lt")
Units298 == StringUnits("1")
Units321 == StringUnits("sqrt")
Units425 == StringUnits("toNumber")
Units466 == StringUnits("nearest")
Units467 == StringUnits("expected")
Units468 == StringUnits("roundRoot")
Units469 == StringUnits("roundsToNearest")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units466, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units467, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units470 == <<4588, 55407, 7, 19>>
Calljclcod4f_4(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units470, Val(c), Undefined, Ok(c.s, <<>>), Units2)
Units471 == StringUnits("Decimal")
Declarejclcod4f_5(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units471, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_4(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 2, Units471) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Assignjclcod4f_7(s, ctx) ==
  LET t == Memberjclcod4f_6(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Memberjclcod4f_8(s, ctx) ==
  LET r == LocalValue(s, 2, Units471) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units34), TRUE, Empty))
Assignjclcod4f_9(s, ctx) ==
  LET t == Memberjclcod4f_8(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units472 == StringUnits("2.2499999999999999")
Units473 == StringUnits("2.25")
Units474 == StringUnits("2.2500000000000001")
Arrayjclcod4f_10(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units75), Ok(a.s, Str(Units472))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units298), Ok(e1.s, Str(Units473))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(<<50>>), Ok(e2.s, Str(Units474))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Units475 == StringUnits("inputs")
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units475, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_10(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units476 == StringUnits("index")
Memberjclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 3, Units475) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, LocalValue(r.s, 1, Units476))
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units477 == <<4588, 55407, 11, 17>>
Newjclcod4f_14(s, ctx) ==
  LET r == LocalValue(s, 2, Units471) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units477, Val(r), Argumentsjclcod4f_13(r.s, ctx), Units471)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units23, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_14(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_16(s, ctx) ==
  LET r == LocalValue(s, 4, Units23) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units321), TRUE, Empty))
Units478 == <<4588, 55407, 12, 19>>
Units479 == StringUnits("value.sqrt")
Calljclcod4f_17(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_16(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units478, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units479)
Memberjclcod4f_18(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_17(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units425), TRUE, Empty))
Units480 == <<4588, 55407, 12, 26>>
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units480, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units466, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_19(t.s, ctx)))
Memberjclcod4f_21(s, ctx) ==
  LET r == LocalValue(s, 4, Units23) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units207), TRUE, Empty))
Units481 == <<4588, 55407, 13, 20>>
Units482 == StringUnits("value.lt")
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units481, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units473)>>), Units482)
Conditionaljclcod4f_23(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units467, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_23(t.s, ctx))
Statementsjclcod4f_25(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_9(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_11(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_15(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_20(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_24(q6.s, ctx), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_25(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 277>>, naming |-> [naming |-> "static", sfi |-> Units468, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_26(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units468, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_26(l1.s, ctx, Str(Units468))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_28(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units466, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units467, TRUE, <<>>))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 278, 303>>, naming |-> [naming |-> "static", sfi |-> Units469, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units469, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units469))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_28(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
        IN [s |-> e1.s, args |-> <<e1.v>>]
  IN FaultActionOf(s, <<114, 111, 117, 110, 100, 82, 111, 111, 116>>, converted, {}, a, "roundRoot throws: ", ", at model.ts:6")
roundRoot(index) == heap' \in ApplyTo(Step2, <<heap, index>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 111, 117, 110, 100, 115, 84, 111, 78, 101, 97, 114, 101, 115, 116>>, converted.args)
roundsToNearest == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \E index \in {0, 1, 2} : roundRoot(index)
Spec == /\ Init
        /\ [][Next]_vars
====
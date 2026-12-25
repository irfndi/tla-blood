---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 225
Units17 == StringUnits("0")
Units26 == StringUnits("1")
Units63 == StringUnits("value")
Units282 == StringUnits("join")
Units303 == StringUnits("chord")
Units356 == StringUnits("major")
Units638 == StringUnits("/")
Units988 == StringUnits("start")
Units1343 == StringUnits("duration")
Units1392 == StringUnits("vocabulary")
Units1433 == StringUnits("chords")
Units1534 == StringUnits("key")
Units1864 == StringUnits("analyze")
Units2436 == StringUnits("tested")
Units2437 == StringUnits("result")
Units2438 == StringUnits("expected")
Units2439 == StringUnits("quarterRest")
Units2440 == StringUnits("heldNote")
Units2441 == StringUnits("changeAtF")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2436, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2437, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2438, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2436, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units2442 == StringUnits("C3")
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units63), Ok(o.s, Str(Units2442))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units988), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units1343), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Objectjclcod4f_7(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units63), Ok(o.s, Str(<<70, 51>>))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units988), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units1343), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units17), Objectjclcod4f_6(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units26), Objectjclcod4f_7(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units17), Ok(a.s, Str(Units356))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Units2443 == StringUnits("C major")
Objectjclcod4f_10(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1534), Ok(o.s, Str(Units2443))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units1392), Arrayjclcod4f_9(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_10(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units2444 == <<4588, 55407, 9, 17>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1864, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2444, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units1864)
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1433), pos)
Units2445 == <<4588, 55407, 12, 49>>
Memberjclcod4f_14(s, ctx) ==
  LET r == MemberValuejclcod4f_13(s, ctx, Units2445) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Declarejclcod4f_15(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units303, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Memberjclcod4f_14(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units303) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units63), pos)
Units2446 == <<4588, 55407, 13, 18>>
Units2447 == StringUnits("@")
Binaryjclcod4f_17(s, ctx) ==
  LET r == MemberValuejclcod4f_16(s, ctx, Units2446) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units2447)))
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units303) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units988), pos)
Units2448 == <<4588, 55407, 13, 38>>
Memberjclcod4f_19(s, ctx) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units2448) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units282), TRUE, Empty))
Units2449 == <<4588, 55407, 13, 44>>
Units2450 == StringUnits("chord.start.join")
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2449, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units638)>>), Units2450)
Binaryjclcod4f_21(s, ctx) ==
  LET r == Binaryjclcod4f_17(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_20(r.s, ctx)))
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2437, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_21(t.s, ctx))
Units2451 == StringUnits("F@3/1")
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2438, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units2451)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_15(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_22(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_23(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_24(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 275>>, naming |-> [naming |-> "static", sfi |-> Units2439, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2439, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units2439))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_28(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units63), Ok(o.s, Str(Units2442))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units988), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units1343), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Arrayjclcod4f_30(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units17), Objectjclcod4f_28(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units26), Objectjclcod4f_7(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == Arrayjclcod4f_30(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_10(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units2452 == <<4588, 55407, 19, 17>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1864, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2452, Val(c), Undefined, Argumentsjclcod4f_33(c.s, ctx), Units1864)
MemberValuejclcod4f_35(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_34(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1433), pos)
Units2453 == <<4588, 55407, 22, 49>>
Memberjclcod4f_36(s, ctx) ==
  LET r == MemberValuejclcod4f_35(s, ctx, Units2453) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Declarejclcod4f_37(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units303, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Memberjclcod4f_36(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2454 == <<4588, 55407, 23, 18>>
Binaryjclcod4f_39(s, ctx) ==
  LET r == MemberValuejclcod4f_16(s, ctx, Units2454) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units2447)))
Units2455 == <<4588, 55407, 23, 38>>
Memberjclcod4f_41(s, ctx) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units2455) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units282), TRUE, Empty))
Units2456 == <<4588, 55407, 23, 44>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_41(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2456, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units638)>>), Units2450)
Binaryjclcod4f_43(s, ctx) ==
  LET r == Binaryjclcod4f_39(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_42(r.s, ctx)))
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2437, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_43(t.s, ctx))
Statementsjclcod4f_46(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_44(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_23(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_46(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 276, 550>>, naming |-> [naming |-> "static", sfi |-> Units2440, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2440, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units2440))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_49(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2436, TRUE, <<>>))
Binaryjclcod4f_50(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2437, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units2438, TRUE, <<>>))
Logicaljclcod4f_51(s, ctx) ==
  LET r == Unaryjclcod4f_49(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_50(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 551, 586>>, naming |-> [naming |-> "static", sfi |-> Units2441, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2441, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_52(l1.s, ctx, Str(Units2441))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_51(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<113, 117, 97, 114, 116, 101, 114, 82, 101, 115, 116>>, converted, {})
quarterRest == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<104, 101, 108, 100, 78, 111, 116, 101>>, converted, {})
heldNote == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 104, 97, 110, 103, 101, 65, 116, 70>>, converted.args)
changeAtF == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ quarterRest
        \/ heldNote
Spec == /\ Init
        /\ [][Next]_vars
====
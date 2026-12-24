---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 462
Units21 == StringUnits("join")
Units31 == <<3>>
Units93 == StringUnits("0")
Units95 == StringUnits("1")
Units633 == StringUnits("deriveColorResults")
Units948 == <<1>>
Units1722 == StringUnits(",")
Arraynve86xys_4205(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units93), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units95), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units96), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Arraynve86xys_4210(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units93), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units95), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units96), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Units2463 == StringUnits("areas")
Units2554 == StringUnits("tested")
Units2555 == StringUnits("result")
Units2556 == StringUnits("expected")
Units2557 == StringUnits("defaultAreas")
Units2558 == StringUnits("explicitAreas")
Units2559 == StringUnits("paletteShares")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2554, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2555, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2556, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2554, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units93), Arraynve86xys_4205(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units95), Arraynve86xys_4210(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2560 == <<4588, 55407, 9, 12>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units633, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2560, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units633)
MemberValuejclcod4f_11(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units2463), pos)
Units2561 == <<4588, 55407, 9, 55>>
Memberjclcod4f_12(s, ctx) ==
  LET r == MemberValuejclcod4f_11(s, ctx, Units2561) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units21), TRUE, Empty))
Units2562 == <<4588, 55407, 9, 61>>
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units2562, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1722)>>))
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2555, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_13(t.s, ctx)))
Units2563 == StringUnits("0.5,0.5")
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2556, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units2563)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 121>>, naming |-> [naming |-> "static", sfi |-> Units2557, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_17(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2557, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_17(l1.s, ctx, Str(Units2557))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_23(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units93), Ok(a.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units948, e |-> -2]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units95), Ok(e1.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units31, e |-> -2]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrayjclcod4f_23(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units2564 == <<4588, 55407, 15, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units633, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2564, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units633)
MemberValuejclcod4f_26(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units2463), pos)
Units2565 == <<4588, 55407, 15, 69>>
Memberjclcod4f_27(s, ctx) ==
  LET r == MemberValuejclcod4f_26(s, ctx, Units2565) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units21), TRUE, Empty))
Units2566 == <<4588, 55407, 15, 75>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units2566, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1722)>>))
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2555, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_28(t.s, ctx)))
Units2567 == StringUnits("0.25,0.75")
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2556, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units2567)))
Statementsjclcod4f_31(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_29(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_30(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 122, 258>>, naming |-> [naming |-> "static", sfi |-> Units2558, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2558, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_32(l1.s, ctx, Str(Units2558))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_34(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2554, TRUE, <<>>))
Binaryjclcod4f_35(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2555, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units2556, TRUE, <<>>))
Logicaljclcod4f_36(s, ctx) ==
  LET r == Unaryjclcod4f_34(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_35(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 259, 294>>, naming |-> [naming |-> "static", sfi |-> Units2559, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_37(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_38(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2559, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_37(l1.s, ctx, Str(Units2559))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_16(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_31(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_36(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 101, 102, 97, 117, 108, 116, 65, 114, 101, 97, 115>>, converted, {})
defaultAreas == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 120, 112, 108, 105, 99, 105, 116, 65, 114, 101, 97, 115>>, converted, {})
explicitAreas == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<112, 97, 108, 101, 116, 116, 101, 83, 104, 97, 114, 101, 115>>, converted.args)
paletteShares == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ defaultAreas
        \/ explicitAreas
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 52
Units385 == StringUnits("RoundingModes")
Units387 == StringUnits("bigDecimal")
Units395 == StringUnits("UP")
Membernve86xys_1561(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units387, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units469), TRUE, Empty))
Units483 == StringUnits("bigDecimal.round")
Units557 == StringUnits("tested")
Units558 == StringUnits("exact")
Units559 == StringUnits("tie")
Units560 == StringUnits("cents")
Units561 == StringUnits("didRoundToCents")
Units562 == StringUnits("roundToHundreds")
Units563 == StringUnits("roundToCents")
Units564 == StringUnits("roundsIntegerToNearestMultiple")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units557, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units558, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units559, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units560, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units561, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_7(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units557, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Unaryjclcod4f_8(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_9(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units387, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units385), pos)
Units565 == <<4588, 55407, 11, 50>>
MemberValuejclcod4f_10(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_9(s, ctx, Units565) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units395), pos)
Units566 == <<4588, 55407, 11, 64>>
Units567 == StringUnits("600")
Argumentsjclcod4f_11(s, ctx) ==
  LET a2 == Unaryjclcod4f_8(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == MemberValuejclcod4f_10(a2.s, ctx, Units566) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Str(Units567), Val(a2), Val(a3)>>)
Units568 == <<4588, 55407, 11, 22>>
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1561(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units568, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx), Units483)
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units558, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_13(t.s, ctx)))
Units569 == StringUnits("250")
Argumentsjclcod4f_16(s, ctx) ==
  LET a2 == Unaryjclcod4f_8(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units569), Val(a2)>>)
Units570 == <<4588, 55407, 12, 20>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1561(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units570, Val(c).f, Val(c).this, Argumentsjclcod4f_16(c.s, ctx), Units483)
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units559, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_18(t.s, ctx)))
Statementsjclcod4f_20(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_7(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_19(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 131>>, naming |-> [naming |-> "static", sfi |-> Units562, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units562, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_21(l1.s, ctx, Str(Units562))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units561, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units571 == <<4588, 55407, 17, 22>>
Units572 == StringUnits("1234.5678")
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1561(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units571, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units572), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units483)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units560, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Statementsjclcod4f_27(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_23(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_26(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 132, 210>>, naming |-> [naming |-> "static", sfi |-> Units563, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_28(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units563, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_28(l1.s, ctx, Str(Units563))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_30(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units557, TRUE, <<>>))
Binaryjclcod4f_31(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units558, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units567)))
Units573 == StringUnits("200")
Binaryjclcod4f_32(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units559, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units573)))
Logicaljclcod4f_33(s, ctx) ==
  LET r == Binaryjclcod4f_31(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_32(r.s, ctx)
Logicaljclcod4f_34(s, ctx) ==
  LET r == Unaryjclcod4f_30(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_33(r.s, ctx)
Unaryjclcod4f_35(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units561, TRUE, <<>>))
Units574 == StringUnits("1234.57")
Binaryjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units560, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units574)))
Logicaljclcod4f_37(s, ctx) ==
  LET r == Unaryjclcod4f_35(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_36(r.s, ctx)
Logicaljclcod4f_38(s, ctx) ==
  LET r == Logicaljclcod4f_34(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_37(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 211, 310>>, naming |-> [naming |-> "static", sfi |-> Units564, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units564, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units564))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_20(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_27(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_38(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 111, 117, 110, 100, 84, 111, 72, 117, 110, 100, 114, 101, 100, 115>>, converted, {}, a, "roundToHundreds throws: ", ", at model.ts:9")
roundToHundreds == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 111, 117, 110, 100, 84, 111, 67, 101, 110, 116, 115>>, converted, {}, a, "roundToCents throws: ", ", at model.ts:15")
roundToCents == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 111, 117, 110, 100, 115, 73, 110, 116, 101, 103, 101, 114, 84, 111, 78, 101, 97, 114, 101, 115, 116, 77, 117, 108, 116, 105, 112, 108, 101>>, converted.args)
roundsIntegerToNearestMultiple == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ roundToHundreds
        \/ roundToCents
Spec == /\ Init
        /\ [][Next]_vars
====
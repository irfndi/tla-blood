---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 52
Units103 == StringUnits("floor")
Units346 == StringUnits("divide")
Units385 == StringUnits("RoundingModes")
Units387 == StringUnits("bigDecimal")
Units388 == StringUnits("CEILING")
Units390 == StringUnits("FLOOR")
Units557 == StringUnits("tested")
Units558 == StringUnits("ceiling")
Units559 == StringUnits("didCheckNegativeFloor")
Units560 == StringUnits("expectedCeiling")
Units561 == StringUnits("didCheckPositiveFloor")
Units562 == StringUnits("checkNegativeCeiling")
Units563 == StringUnits("checkNegativeFloor")
Units564 == StringUnits("checkPositiveRounding")
Units565 == StringUnits("directedModesRespectSign")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units557, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units558, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units103, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units559, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units560, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units561, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_8(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units557, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units566 == StringUnits("-3")
Assignjclcod4f_9(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units560, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units566)))
MemberValuejclcod4f_10(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units387, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units385), pos)
Units567 == <<4588, 55407, 13, 56>>
MemberValuejclcod4f_11(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_10(s, ctx, Units567) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units388), pos)
Units568 == <<4588, 55407, 13, 70>>
Units569 == StringUnits("-7")
Units570 == StringUnits("2")
Argumentsjclcod4f_12(s, ctx) ==
  LET a4 == MemberValuejclcod4f_11(s, ctx, Units568) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units569), Str(Units570), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a4)>>)
Memberjclcod4f_13(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units387, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units346), TRUE, Empty))
Units571 == <<4588, 55407, 13, 24>>
Units572 == StringUnits("bigDecimal.divide")
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units571, Val(c).f, Val(c).this, Argumentsjclcod4f_12(c.s, ctx), Units572)
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units558, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_14(t.s, ctx)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_8(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 131>>, naming |-> [naming |-> "static", sfi |-> Units562, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_17(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units562, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_17(l1.s, ctx, Str(Units562))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units559, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units561, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, False))
Units573 == <<4588, 55407, 19, 54>>
MemberValuejclcod4f_22(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_10(s, ctx, Units573) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units390), pos)
Units574 == <<4588, 55407, 19, 68>>
Argumentsjclcod4f_23(s, ctx) ==
  LET a4 == MemberValuejclcod4f_22(s, ctx, Units574) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units569), Str(Units570), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a4)>>)
Units575 == <<4588, 55407, 19, 22>>
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units575, Val(c).f, Val(c).this, Argumentsjclcod4f_23(c.s, ctx), Units572)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units103, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Statementsjclcod4f_27(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_19(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_20(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_26(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 132, 280>>, naming |-> [naming |-> "static", sfi |-> Units563, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_28(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units563, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_28(l1.s, ctx, Str(Units563))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units576 == StringUnits("4")
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units560, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units576)))
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units559, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, False))
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units561, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units577 == <<4588, 55407, 27, 55>>
MemberValuejclcod4f_35(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_10(s, ctx, Units577) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units388), pos)
Units578 == <<4588, 55407, 27, 69>>
Units579 == StringUnits("7")
Argumentsjclcod4f_36(s, ctx) ==
  LET a4 == MemberValuejclcod4f_35(s, ctx, Units578) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units579), Str(Units570), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a4)>>)
Units580 == <<4588, 55407, 27, 24>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units580, Val(c).f, Val(c).this, Argumentsjclcod4f_36(c.s, ctx), Units572)
Assignjclcod4f_39(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units558, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_38(t.s, ctx)))
Units581 == <<4588, 55407, 28, 53>>
MemberValuejclcod4f_41(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_10(s, ctx, Units581) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units390), pos)
Units582 == <<4588, 55407, 28, 67>>
Argumentsjclcod4f_42(s, ctx) ==
  LET a4 == MemberValuejclcod4f_41(s, ctx, Units582) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units579), Str(Units570), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a4)>>)
Units583 == <<4588, 55407, 28, 22>>
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units583, Val(c).f, Val(c).this, Argumentsjclcod4f_42(c.s, ctx), Units572)
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units103, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_44(t.s, ctx)))
Statementsjclcod4f_46(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_8(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_31(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_32(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_33(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_39(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_45(q5.s, ctx), Val(q5))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 281, 548>>, naming |-> [naming |-> "static", sfi |-> Units564, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units564, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units564))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_49(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units557, TRUE, <<>>))
Binaryjclcod4f_50(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units558, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units560, TRUE, <<>>))
Logicaljclcod4f_51(s, ctx) ==
  LET r == Unaryjclcod4f_49(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_50(r.s, ctx)
Unaryjclcod4f_52(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units559, TRUE, <<>>))
Units584 == StringUnits("-4")
Binaryjclcod4f_53(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units103, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units584)))
Logicaljclcod4f_54(s, ctx) ==
  LET r == Unaryjclcod4f_52(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_53(r.s, ctx)
Logicaljclcod4f_55(s, ctx) ==
  LET r == Logicaljclcod4f_51(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_54(r.s, ctx)
Unaryjclcod4f_56(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units561, TRUE, <<>>))
Units585 == StringUnits("3")
Binaryjclcod4f_57(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units103, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units585)))
Logicaljclcod4f_58(s, ctx) ==
  LET r == Unaryjclcod4f_56(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_57(r.s, ctx)
Logicaljclcod4f_59(s, ctx) ==
  LET r == Logicaljclcod4f_55(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_58(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 549, 691>>, naming |-> [naming |-> "static", sfi |-> Units565, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_60(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_61(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units565, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_60(l1.s, ctx, Str(Units565))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_16(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_27(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_46(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_59(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 78, 101, 103, 97, 116, 105, 118, 101, 67, 101, 105, 108, 105, 110, 103>>, converted, {}, a, "checkNegativeCeiling throws: ", ", at model.ts:10")
checkNegativeCeiling == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 78, 101, 103, 97, 116, 105, 118, 101, 70, 108, 111, 111, 114>>, converted, {}, a, "checkNegativeFloor throws: ", ", at model.ts:16")
checkNegativeFloor == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 80, 111, 115, 105, 116, 105, 118, 101, 82, 111, 117, 110, 100, 105, 110, 103>>, converted, {}, a, "checkPositiveRounding throws: ", ", at model.ts:22")
checkPositiveRounding == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<100, 105, 114, 101, 99, 116, 101, 100, 77, 111, 100, 101, 115, 82, 101, 115, 112, 101, 99, 116, 83, 105, 103, 110>>, converted.args)
directedModesRespectSign == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkNegativeCeiling
        \/ checkNegativeFloor
        \/ checkPositiveRounding
Spec == /\ Init
        /\ [][Next]_vars
====
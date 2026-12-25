---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 80
Units351 == StringUnits("format")
Units497 == StringUnits("dayjs")
Units610 == StringUnits("nextBusinessDay")
Units618 == StringUnits("prevBusinessDay")
Units671 == StringUnits("tested")
Units672 == StringUnits("result")
Units673 == StringUnits("expected")
Units674 == StringUnits("fromMonday")
Units675 == StringUnits("fromTuesday")
Units676 == StringUnits("previousMonday")
Units677 == StringUnits("matchesSchedule")
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units671, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_8(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units672, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units673, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_10(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units671, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units680 == <<4588, 55407, 12, 12>>
Units681 == StringUnits("2025-01-06")
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units497, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units680, Val(c), Undefined, Ok(c.s, <<Str(Units681)>>), Units497)
Memberjclcod4f_12(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units610), TRUE, Empty))
Units682 == <<4588, 55407, 12, 32>>
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units682, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Memberjclcod4f_14(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units351), TRUE, Empty))
Units683 == <<4588, 55407, 12, 50>>
Units684 == StringUnits("YYYY-MM-DD")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units683, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units684)>>))
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units672, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_15(t.s, ctx)))
Units685 == StringUnits("2025-01-13")
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units673, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units685)))
Statementsjclcod4f_18(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_10(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_16(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_17(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 124>>, naming |-> [naming |-> "static", sfi |-> Units674, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units674, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_19(l1.s, ctx, Str(Units674))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units686 == <<4588, 55407, 18, 12>>
Units687 == StringUnits("2025-01-07")
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units497, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units686, Val(c), Undefined, Ok(c.s, <<Str(Units687)>>), Units497)
Memberjclcod4f_23(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units610), TRUE, Empty))
Units688 == <<4588, 55407, 18, 32>>
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units688, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Memberjclcod4f_25(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units351), TRUE, Empty))
Units689 == <<4588, 55407, 18, 50>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units689, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units684)>>))
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units672, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_26(t.s, ctx)))
Statementsjclcod4f_29(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_10(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_27(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_17(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 125, 248>>, naming |-> [naming |-> "static", sfi |-> Units675, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_30(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units675, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_30(l1.s, ctx, Str(Units675))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units690 == <<4588, 55407, 24, 12>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units497, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units690, Val(c), Undefined, Ok(c.s, <<Str(Units681)>>), Units497)
Memberjclcod4f_34(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_33(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units618), TRUE, Empty))
Units691 == <<4588, 55407, 24, 32>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units691, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Memberjclcod4f_36(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units351), TRUE, Empty))
Units692 == <<4588, 55407, 24, 50>>
Calljclcod4f_37(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_36(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units692, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units684)>>))
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units672, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_37(t.s, ctx)))
Units693 == StringUnits("2024-12-30")
Assignjclcod4f_39(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units673, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units693)))
Statementsjclcod4f_40(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_10(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_38(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_39(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 249, 372>>, naming |-> [naming |-> "static", sfi |-> Units676, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units676, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units676))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_43(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units671, TRUE, <<>>))
Binaryjclcod4f_44(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units672, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units673, TRUE, <<>>))
Logicaljclcod4f_45(s, ctx) ==
  LET r == Unaryjclcod4f_43(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_44(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 373, 408>>, naming |-> [naming |-> "static", sfi |-> Units677, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_46(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_47(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units677, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_46(l1.s, ctx, Str(Units677))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_18(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_29(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_40(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_45(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 114, 111, 109, 77, 111, 110, 100, 97, 121>>, converted, {}, a, "fromMonday throws: ", ", at model.ts:10")
fromMonday == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 114, 111, 109, 84, 117, 101, 115, 100, 97, 121>>, converted, {}, a, "fromTuesday throws: ", ", at model.ts:16")
fromTuesday == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 114, 101, 118, 105, 111, 117, 115, 77, 111, 110, 100, 97, 121>>, converted, {}, a, "previousMonday throws: ", ", at model.ts:22")
previousMonday == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 97, 116, 99, 104, 101, 115, 83, 99, 104, 101, 100, 117, 108, 101>>, converted.args)
matchesSchedule == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ fromMonday
        \/ fromTuesday
        \/ previousMonday
Spec == /\ Init
        /\ [][Next]_vars
====
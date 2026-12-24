---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units30 == StringUnits("String")
Units19 == StringUnits("date")
Units25 == StringUnits("format")
Units9 == StringUnits("dayjs")
Units13 == StringUnits("isoWeeksInYear")
Units8 == StringUnits("isLeapYear")
Units1 == StringUnits("read")
Units2 == StringUnits("tested")
Units3 == StringUnits("result")
Units4 == StringUnits("expected")
Units5 == StringUnits("readCount")
Units6 == StringUnits("readLeapYear")
Units7 == StringUnits("keepsStartDate")
Units17 == <<4588, 55407, 11, 16>>
Units18 == StringUnits("2024-01-01")
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units17, Val(c), Undefined, Ok(c.s, <<Str(Units18)>>), Units9)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units19, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_11(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_13(s, ctx) ==
  LET r == LocalValue(s, 2, Units19) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units13), TRUE, Empty))
Units20 == <<4588, 55407, 12, 19>>
Units21 == StringUnits("date.isoWeeksInYear")
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units20, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units21)
Memberjclcod4f_15(s, ctx) ==
  LET r == LocalValue(s, 2, Units19) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units8), TRUE, Empty))
Units22 == <<4588, 55407, 13, 13>>
Units23 == StringUnits("date.isLeapYear")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units22, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units23)
Units24 == StringUnits("weeks")
Ifjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 1, Units24) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, GetValueThen(Calljclcod4f_14(r.s, ctx))) ELSE UpdateEmptyThen(Undefined, GetValueThen(Calljclcod4f_16(r.s, ctx)))
Memberjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 2, Units19) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units25), TRUE, Empty))
Units26 == <<4588, 55407, 14, 15>>
Units27 == StringUnits("YYYY-MM-DD")
Units28 == StringUnits("date.format")
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units26, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units27)>>), Units28)
Statementsjclcod4f_20(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_12(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Ifjclcod4f_17(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_19(q2.s, ctx))), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_20(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 157>>, naming |-> [naming |-> "static", sfi |-> Units1, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_21(l1.s, ctx, Str(Units1))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_23(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units29 == <<4588, 55407, 23, 19>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units29, Val(c), Undefined, Ok(c.s, <<True>>), Units1)
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units31 == <<4588, 55407, 23, 12>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units30, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units31, Val(c), Undefined, Argumentsjclcod4f_28(c.s, ctx), Units30)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units18)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_26(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_30(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_31(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 158, 241>>, naming |-> [naming |-> "static", sfi |-> Units5, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units5))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units32 == <<4588, 55407, 29, 19>>
Calljclcod4f_36(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units32, Val(c), Undefined, Ok(c.s, <<False>>), Units1)
Argumentsjclcod4f_37(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_36(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units33 == <<4588, 55407, 29, 12>>
Calljclcod4f_38(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units30, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units33, Val(c), Undefined, Argumentsjclcod4f_37(c.s, ctx), Units30)
Assignjclcod4f_39(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_38(t.s, ctx)))
Statementsjclcod4f_41(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_26(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_39(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_31(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 242, 326>>, naming |-> [naming |-> "static", sfi |-> Units6, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units6))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_44(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>))
Binaryjclcod4f_45(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4, TRUE, <<>>))
Logicaljclcod4f_46(s, ctx) ==
  LET r == Unaryjclcod4f_44(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_45(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 327, 362>>, naming |-> [naming |-> "static", sfi |-> Units7, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units7))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_32(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_41(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_46(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 97, 100, 67, 111, 117, 110, 116>>, converted, {})
readCount == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 97, 100, 76, 101, 97, 112, 89, 101, 97, 114>>, converted, {})
readLeapYear == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 83, 116, 97, 114, 116, 68, 97, 116, 101>>, converted.args)
keepsStartDate == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ readCount
        \/ readLeapYear
Spec == /\ Init
        /\ [][Next]_vars
====
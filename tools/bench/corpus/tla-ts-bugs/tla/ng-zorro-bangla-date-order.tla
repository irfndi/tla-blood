---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1
Units7 == StringUnits("transCompatFormat")
Units54 == StringUnits("locale")
Units76 == StringUnits("dateFormat")
Units79 == StringUnits("dateTimeFormat")
Units101 == StringUnits("lang")
Units180 == StringUnits("DatePicker")
Units182 == StringUnits("Calendar")
Units196 == StringUnits("tested")
Units197 == StringUnits("result")
Units198 == StringUnits("expected")
Units199 == StringUnits("pickerDate")
Units200 == StringUnits("calendarDate")
Units201 == StringUnits("pickerTime")
Units202 == StringUnits("datesPutDayFirst")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units196, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units197, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units198, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units196, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_6(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units54, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units180), pos)
Units203 == <<4588, 55407, 10, 37>>
MemberValuejclcod4f_7(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units203) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units101), pos)
Units204 == <<4588, 55407, 10, 48>>
MemberValuejclcod4f_8(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_7(s, ctx, Units204) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units76), pos)
Units205 == <<4588, 55407, 10, 53>>
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == MemberValuejclcod4f_8(s, ctx, Units205) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units206 == <<4588, 55407, 10, 12>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units206, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units7)
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units197, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_10(t.s, ctx)))
Units207 == StringUnits("d/M/yyyy")
Assignjclcod4f_12(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units198, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units207)))
Statementsjclcod4f_13(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_12(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 116>>, naming |-> [naming |-> "static", sfi |-> Units199, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_14(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units199, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_14(l1.s, ctx, Str(Units199))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units54, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units182), pos)
Units208 == <<4588, 55407, 16, 37>>
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_17(s, ctx, Units208) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units101), pos)
Units209 == <<4588, 55407, 16, 46>>
MemberValuejclcod4f_19(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units209) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units76), pos)
Units210 == <<4588, 55407, 16, 51>>
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == MemberValuejclcod4f_19(s, ctx, Units210) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units211 == <<4588, 55407, 16, 12>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units211, Val(c), Undefined, Argumentsjclcod4f_20(c.s, ctx), Units7)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units197, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_21(t.s, ctx)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_22(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_12(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 117, 230>>, naming |-> [naming |-> "static", sfi |-> Units200, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units200, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units200))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units212 == <<4588, 55407, 22, 37>>
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units212) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units101), pos)
Units213 == <<4588, 55407, 22, 48>>
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units213) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units79), pos)
Units214 == <<4588, 55407, 22, 53>>
Argumentsjclcod4f_31(s, ctx) ==
  LET a1 == MemberValuejclcod4f_30(s, ctx, Units214) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units215 == <<4588, 55407, 22, 12>>
Calljclcod4f_32(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units215, Val(c), Undefined, Argumentsjclcod4f_31(c.s, ctx), Units7)
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units197, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_32(t.s, ctx)))
Units216 == StringUnits("d/M/yyyy HH:mm:ss")
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units198, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units216)))
Statementsjclcod4f_35(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_33(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_34(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 231, 359>>, naming |-> [naming |-> "static", sfi |-> Units201, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units201, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units201))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_38(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units196, TRUE, <<>>))
Binaryjclcod4f_39(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units197, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units198, TRUE, <<>>))
Logicaljclcod4f_40(s, ctx) ==
  LET r == Unaryjclcod4f_38(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_39(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 360, 395>>, naming |-> [naming |-> "static", sfi |-> Units202, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units202, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units202))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_13(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_24(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_35(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_40(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 105, 99, 107, 101, 114, 68, 97, 116, 101>>, converted, {})
pickerDate == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 97, 108, 101, 110, 100, 97, 114, 68, 97, 116, 101>>, converted, {})
calendarDate == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 105, 99, 107, 101, 114, 84, 105, 109, 101>>, converted, {})
pickerTime == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<100, 97, 116, 101, 115, 80, 117, 116, 68, 97, 121, 70, 105, 114, 115, 116>>, converted.args)
datesPutDayFirst == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ pickerDate
        \/ calendarDate
        \/ pickerTime
Spec == /\ Init
        /\ [][Next]_vars
====
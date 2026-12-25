---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1400
Units388 == StringUnits("queryFrom")
Units475 == StringUnits("ZoneOffset")
Units883 == StringUnits("query")
Units1182 == StringUnits("result")
Membernve86xys_3832(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units880, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1914), TRUE, Empty))
Units2007 == StringUnits("TemporalQueries.offset")
Units2743 == StringUnits("ofHoursMinutes")
Membernve86xys_6376(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units503, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units192), TRUE, Empty))
Units2929 == StringUnits("OffsetDateTime.of")
Units5214 == StringUnits("String")
Units9640 == StringUnits("tested")
Units9641 == StringUnits("expected")
Units9642 == StringUnits("directQuery")
Units9643 == StringUnits("dateTimeQuery")
Units9644 == StringUnits("meetingOffset")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9640, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1182, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9641, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_5(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units475, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2743), TRUE, Empty))
Units9645 == <<4588, 55407, 8, 72>>
Units9646 == StringUnits("ZoneOffset.ofHoursMinutes")
Calljclcod4f_6(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_5(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9645, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0])>>), Units9646)
Argumentsjclcod4f_7(s, ctx) ==
  LET a8 == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(a8) THEN a8 ELSE
  Ok(a8.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2024, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 9, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a8)>>)
Units9647 == <<4588, 55407, 8, 34>>
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_6376(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9647, Val(c).f, Val(c).this, Argumentsjclcod4f_7(c.s, ctx), Units2929)
Units9648 == StringUnits("meeting")
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units9648, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_9(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units9640, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units9648) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units9649 == <<4588, 55407, 10, 35>>
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_3832(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9649, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2007)
Memberjclcod4f_15(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_14(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units388), TRUE, Empty))
Units9650 == <<4588, 55407, 10, 44>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units9650, Val(c).f, Val(c).this, Argumentsjclcod4f_12(c.s, ctx))
Argumentsjclcod4f_17(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units9651 == <<4588, 55407, 10, 12>>
Calljclcod4f_18(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5214, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9651, Val(c), Undefined, Argumentsjclcod4f_17(c.s, ctx), Units5214)
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1182, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_18(t.s, ctx)))
Units9652 == StringUnits("+05:30")
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units9641, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units9652)))
Statementsjclcod4f_21(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_10(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_19(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_20(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_21(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 208>>, naming |-> [naming |-> "static", sfi |-> Units9642, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_22(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_23(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9642, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_22(l1.s, ctx, Str(Units9642))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units9653 == <<4588, 55407, 15, 72>>
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_5(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9653, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0])>>), Units9646)
Argumentsjclcod4f_26(s, ctx) ==
  LET a8 == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(a8) THEN a8 ELSE
  Ok(a8.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2024, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 9, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a8)>>)
Units9654 == <<4588, 55407, 15, 34>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_6376(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9654, Val(c).f, Val(c).this, Argumentsjclcod4f_26(c.s, ctx), Units2929)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units9648, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_28(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units9655 == <<4588, 55407, 17, 49>>
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_3832(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9655, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2007)
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_32(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_34(s, ctx) ==
  LET r == LocalValue(s, 1, Units9648) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units883), TRUE, Empty))
Units9656 == <<4588, 55407, 17, 27>>
Units9657 == StringUnits("meeting.query")
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9656, Val(c).f, Val(c).this, Argumentsjclcod4f_33(c.s, ctx), Units9657)
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units9658 == <<4588, 55407, 17, 12>>
Calljclcod4f_37(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5214, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9658, Val(c), Undefined, Argumentsjclcod4f_36(c.s, ctx), Units5214)
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1182, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_37(t.s, ctx)))
Statementsjclcod4f_40(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_29(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_38(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_20(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_40(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 209, 412>>, naming |-> [naming |-> "static", sfi |-> Units9643, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9643, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units9643))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_43(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units9640, TRUE, <<>>))
Binaryjclcod4f_44(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1182, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units9641, TRUE, <<>>))
Logicaljclcod4f_45(s, ctx) ==
  LET r == Unaryjclcod4f_43(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_44(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 413, 448>>, naming |-> [naming |-> "static", sfi |-> Units9644, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_46(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_47(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9644, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_46(l1.s, ctx, Str(Units9644))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_45(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 105, 114, 101, 99, 116, 81, 117, 101, 114, 121>>, converted, {})
directQuery == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 97, 116, 101, 84, 105, 109, 101, 81, 117, 101, 114, 121>>, converted, {})
dateTimeQuery == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 101, 101, 116, 105, 110, 103, 79, 102, 102, 115, 101, 116>>, converted.args)
meetingOffset == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ directQuery
        \/ dateTimeQuery
Spec == /\ Init
        /\ [][Next]_vars
====
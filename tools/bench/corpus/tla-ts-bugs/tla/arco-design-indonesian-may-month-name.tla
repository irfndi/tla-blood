---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 67
Units15 == StringUnits("Calendar")
Units132 == StringUnits("month")
Units203 == StringUnits("locale")
Units616 == StringUnits("April")
Units617 == StringUnits("May")
Units642 == StringUnits("long")
Units643 == StringUnits("short")
Units775 == StringUnits("DatePicker")
Units788 == StringUnits("tested")
Units789 == StringUnits("result")
Units790 == StringUnits("expected")
Units791 == StringUnits("mayTitle")
Units792 == StringUnits("mayPanel")
Units793 == StringUnits("aprilTitle")
Units794 == StringUnits("calendarLabelMatchesKey")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units788, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units789, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units790, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units788, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_6(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units203, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units15), pos)
Units795 == <<4588, 55407, 9, 19>>
MemberValuejclcod4f_7(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units795) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units132), pos)
Units796 == <<4588, 55407, 9, 28>>
MemberValuejclcod4f_8(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_7(s, ctx, Units796) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units642), pos)
Units797 == <<4588, 55407, 9, 34>>
MemberValuejclcod4f_9(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_8(s, ctx, Units797) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units617), pos)
Units798 == <<4588, 55407, 9, 39>>
Assignjclcod4f_10(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units789, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_9(t.s, ctx, Units798))
Units799 == StringUnits("Mei")
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units790, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units799)))
Statementsjclcod4f_12(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_10(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_11(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 89>>, naming |-> [naming |-> "static", sfi |-> Units791, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_13(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units791, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_13(l1.s, ctx, Str(Units791))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units203, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units775), pos)
Units800 == <<4588, 55407, 15, 19>>
MemberValuejclcod4f_17(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_16(s, ctx, Units800) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units15), pos)
Units801 == <<4588, 55407, 15, 30>>
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_17(s, ctx, Units801) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units132), pos)
Units802 == <<4588, 55407, 15, 39>>
MemberValuejclcod4f_19(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units802) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units643), pos)
Units803 == <<4588, 55407, 15, 45>>
MemberValuejclcod4f_20(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_19(s, ctx, Units803) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units617), pos)
Units804 == <<4588, 55407, 15, 51>>
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units789, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_20(t.s, ctx, Units804))
Statementsjclcod4f_23(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_21(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_11(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 90, 190>>, naming |-> [naming |-> "static", sfi |-> Units792, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_24(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units792, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_24(l1.s, ctx, Str(Units792))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units805 == <<4588, 55407, 21, 19>>
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units805) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units132), pos)
Units806 == <<4588, 55407, 21, 28>>
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_28(s, ctx, Units806) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units642), pos)
Units807 == <<4588, 55407, 21, 34>>
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units807) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units616), pos)
Units808 == <<4588, 55407, 21, 39>>
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units789, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_30(t.s, ctx, Units808))
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units790, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units616)))
Statementsjclcod4f_33(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_31(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_32(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 191, 283>>, naming |-> [naming |-> "static", sfi |-> Units793, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units793, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units793))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_36(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units788, TRUE, <<>>))
Binaryjclcod4f_37(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units789, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units790, TRUE, <<>>))
Logicaljclcod4f_38(s, ctx) ==
  LET r == Unaryjclcod4f_36(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_37(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 284, 319>>, naming |-> [naming |-> "static", sfi |-> Units794, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units794, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units794))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_12(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_23(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_33(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_38(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 97, 121, 84, 105, 116, 108, 101>>, converted, {})
mayTitle == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 97, 121, 80, 97, 110, 101, 108>>, converted, {})
mayPanel == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 112, 114, 105, 108, 84, 105, 116, 108, 101>>, converted, {})
aprilTitle == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 97, 108, 101, 110, 100, 97, 114, 76, 97, 98, 101, 108, 77, 97, 116, 99, 104, 101, 115, 75, 101, 121>>, converted.args)
calendarLabelMatchesKey == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ mayTitle
        \/ mayPanel
        \/ aprilTitle
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units465 == StringUnits("yyyy")
Units779 == StringUnits("MM")
Units781 == StringUnits("dd")
Units783 == StringUnits("HH")
Units784 == StringUnits("mm")
Units785 == StringUnits("ss")
Units787 == StringUnits("formats")
Units1037 == StringUnits("countdown")
Units1043 == StringUnits("vxe")
Units1044 == StringUnits("tested")
Units1045 == StringUnits("result")
Units1046 == StringUnits("expected")
Units1047 == StringUnits("monthDayMinute")
Units1048 == StringUnits("yearHourSecond")
Units1049 == StringUnits("labelsMatchUnits")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1044, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1045, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1046, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1044, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1050 == StringUnits("it")
MemberValuejclcod4f_6(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units1050, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1043), pos)
Units1051 == <<4588, 55407, 9, 15>>
MemberValuejclcod4f_7(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units1051) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1037), pos)
Units1052 == <<4588, 55407, 9, 19>>
MemberValuejclcod4f_8(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_7(s, ctx, Units1052) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units787), pos)
Units1053 == <<4588, 55407, 9, 29>>
MemberValuejclcod4f_9(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_8(s, ctx, Units1053) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units779), pos)
Units1054 == <<4588, 55407, 9, 37>>
Units1055 == StringUnits(" / ")
Binaryjclcod4f_10(s, ctx) ==
  LET r == MemberValuejclcod4f_9(s, ctx, Units1054) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units1055)))
Units1056 == <<4588, 55407, 9, 53>>
MemberValuejclcod4f_12(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units1056) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1037), pos)
Units1057 == <<4588, 55407, 9, 57>>
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_12(s, ctx, Units1057) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units787), pos)
Units1058 == <<4588, 55407, 9, 67>>
MemberValuejclcod4f_14(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_13(s, ctx, Units1058) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units781), pos)
Units1059 == <<4588, 55407, 9, 75>>
Binaryjclcod4f_15(s, ctx) ==
  LET r == Binaryjclcod4f_10(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_14(r.s, ctx, Units1059))
Binaryjclcod4f_16(s, ctx) ==
  LET r == Binaryjclcod4f_15(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units1055)))
Units1060 == <<4588, 55407, 9, 91>>
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units1060) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1037), pos)
Units1061 == <<4588, 55407, 9, 95>>
MemberValuejclcod4f_19(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_18(s, ctx, Units1061) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units787), pos)
Units1062 == <<4588, 55407, 9, 105>>
MemberValuejclcod4f_20(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_19(s, ctx, Units1062) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units784), pos)
Units1063 == <<4588, 55407, 9, 113>>
Binaryjclcod4f_21(s, ctx) ==
  LET r == Binaryjclcod4f_16(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_20(r.s, ctx, Units1063))
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1045, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_21(t.s, ctx))
Units1064 == StringUnits("mese / giorno / minuto")
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1046, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1064)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_22(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_23(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 181>>, naming |-> [naming |-> "static", sfi |-> Units1047, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1047, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units1047))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1065 == <<4588, 55407, 15, 15>>
MemberValuejclcod4f_29(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units1065) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1037), pos)
Units1066 == <<4588, 55407, 15, 19>>
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_29(s, ctx, Units1066) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units787), pos)
Units1067 == <<4588, 55407, 15, 29>>
MemberValuejclcod4f_31(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units1067) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units465), pos)
Units1068 == <<4588, 55407, 15, 37>>
Binaryjclcod4f_32(s, ctx) ==
  LET r == MemberValuejclcod4f_31(s, ctx, Units1068) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units1055)))
Units1069 == <<4588, 55407, 15, 55>>
MemberValuejclcod4f_34(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units1069) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1037), pos)
Units1070 == <<4588, 55407, 15, 59>>
MemberValuejclcod4f_35(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_34(s, ctx, Units1070) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units787), pos)
Units1071 == <<4588, 55407, 15, 69>>
MemberValuejclcod4f_36(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_35(s, ctx, Units1071) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units783), pos)
Units1072 == <<4588, 55407, 15, 77>>
Binaryjclcod4f_37(s, ctx) ==
  LET r == Binaryjclcod4f_32(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_36(r.s, ctx, Units1072))
Binaryjclcod4f_38(s, ctx) ==
  LET r == Binaryjclcod4f_37(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units1055)))
Units1073 == <<4588, 55407, 15, 93>>
MemberValuejclcod4f_40(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_6(s, ctx, Units1073) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units1037), pos)
Units1074 == <<4588, 55407, 15, 97>>
MemberValuejclcod4f_41(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_40(s, ctx, Units1074) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units787), pos)
Units1075 == <<4588, 55407, 15, 107>>
MemberValuejclcod4f_42(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_41(s, ctx, Units1075) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units785), pos)
Units1076 == <<4588, 55407, 15, 115>>
Binaryjclcod4f_43(s, ctx) ==
  LET r == Binaryjclcod4f_38(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_42(r.s, ctx, Units1076))
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1045, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_43(t.s, ctx))
Units1077 == StringUnits("Anno / ora / Secondo")
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1046, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1077)))
Statementsjclcod4f_46(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_44(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_45(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 182, 362>>, naming |-> [naming |-> "static", sfi |-> Units1048, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1048, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units1048))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_49(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1044, TRUE, <<>>))
Binaryjclcod4f_50(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1045, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1046, TRUE, <<>>))
Logicaljclcod4f_51(s, ctx) ==
  LET r == Unaryjclcod4f_49(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_50(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 363, 398>>, naming |-> [naming |-> "static", sfi |-> Units1049, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1049, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_52(l1.s, ctx, Str(Units1049))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_24(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_46(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_51(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 111, 110, 116, 104, 68, 97, 121, 77, 105, 110, 117, 116, 101>>, converted, {})
monthDayMinute == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<121, 101, 97, 114, 72, 111, 117, 114, 83, 101, 99, 111, 110, 100>>, converted, {})
yearHourSecond == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 97, 98, 101, 108, 115, 77, 97, 116, 99, 104, 85, 110, 105, 116, 115>>, converted.args)
labelsMatchUnits == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ monthDayMinute
        \/ yearHourSecond
Spec == /\ Init
        /\ [][Next]_vars
====
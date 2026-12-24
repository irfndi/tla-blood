---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 132
Units105 == StringUnits("string")
Units127 == StringUnits("locale")
Units518 == StringUnits("dayjs")
Units542 == StringUnits("yy")
Units546 == StringUnits("relativeTime")
Units563 == StringUnits("%d")
Units582 == StringUnits("from")
Units950 == StringUnits("tested")
Units951 == StringUnits("result")
Units952 == StringUnits("expected")
Units953 == StringUnits("fiveYearsAgo")
Units954 == StringUnits("oneYearAgo")
Units955 == StringUnits("readTemplate")
Units956 == StringUnits("yearLabelMatchesCount")
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units950, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units951, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units952, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_8(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units950, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units959 == <<4588, 55407, 13, 53>>
Units960 == <<5245, 18017, 1>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units518, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units959, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units960, e |-> 10])>>), Units518)
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units127, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units961 == <<4588, 55407, 13, 12>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units518, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units961, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<11631, 13315, 1>>, e |-> 10])>>), Units518)
Memberjclcod4f_13(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units127), TRUE, Empty))
Units962 == <<4588, 55407, 13, 33>>
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units962, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx))
Memberjclcod4f_15(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_14(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units582), TRUE, Empty))
Units963 == <<4588, 55407, 13, 48>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units963, Val(c).f, Val(c).this, Argumentsjclcod4f_10(c.s, ctx))
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units951, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_16(t.s, ctx)))
Units964 == StringUnits("5 snin ilu")
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units952, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units964)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_8(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_17(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 128>>, naming |-> [naming |-> "static", sfi |-> Units953, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units953, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units953))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units965 == <<4588, 55407, 19, 53>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units518, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units965, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units960, e |-> 10])>>), Units518)
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_23(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units966 == <<4588, 55407, 19, 12>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units518, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units966, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<21529, 24922>>, e |-> 11])>>), Units518)
Memberjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units127), TRUE, Empty))
Units967 == <<4588, 55407, 19, 33>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units967, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx))
Memberjclcod4f_29(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units582), TRUE, Empty))
Units968 == <<4588, 55407, 19, 48>>
Calljclcod4f_30(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units968, Val(c).f, Val(c).this, Argumentsjclcod4f_24(c.s, ctx))
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units951, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_30(t.s, ctx)))
Units969 == StringUnits("sena ilu")
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units952, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units969)))
Statementsjclcod4f_33(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_8(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_31(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_32(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 129, 254>>, naming |-> [naming |-> "static", sfi |-> Units954, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units954, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units954))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_37(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units127, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units546), pos)
Units970 == <<4588, 55407, 25, 24>>
MemberValuejclcod4f_38(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_37(s, ctx, Units970) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units542), pos)
Units971 == StringUnits("years")
Units972 == <<4588, 55407, 25, 37>>
Declarejclcod4f_39(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units971, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), MemberValuejclcod4f_38(l1.s, ctx, Units972)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Typeofjclcod4f_40(s, ctx) ==
  TypeofThen(Ok(s, LocalReference(1, TRUE, Units971, TRUE)))
Binaryjclcod4f_41(s, ctx) ==
  LET r == Typeofjclcod4f_40(s, ctx) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units105)))
Units973 == StringUnits("includes")
Memberjclcod4f_42(s, ctx) ==
  LET r == LocalValue(s, 1, Units971) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units973), TRUE, Empty))
Units974 == <<4588, 55407, 26, 47>>
Units975 == StringUnits("years.includes")
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_42(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units974, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units563)>>), Units975)
Logicaljclcod4f_44(s, ctx) ==
  LET r == Binaryjclcod4f_41(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE GetValueThen(Calljclcod4f_43(r.s, ctx))
Units976 == StringUnits("template")
Units977 == StringUnits("missing")
Conditionaljclcod4f_45(s, ctx) ==
  LET r == Logicaljclcod4f_44(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units976)) ELSE Ok(r.s, Str(Units977))
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units951, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_45(t.s, ctx))
Assignjclcod4f_47(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units952, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units976)))
Statementsjclcod4f_48(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_8(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_39(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_46(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_47(q3.s, ctx), Val(q3))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_48(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 255, 432>>, naming |-> [naming |-> "static", sfi |-> Units955, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_49(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units955, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_49(l1.s, ctx, Str(Units955))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_51(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units950, TRUE, <<>>))
Binaryjclcod4f_52(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units951, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units952, TRUE, <<>>))
Logicaljclcod4f_53(s, ctx) ==
  LET r == Unaryjclcod4f_51(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_52(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 433, 468>>, naming |-> [naming |-> "static", sfi |-> Units956, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_54(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_55(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units956, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_54(l1.s, ctx, Str(Units956))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_19(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_33(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_53(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 105, 118, 101, 89, 101, 97, 114, 115, 65, 103, 111>>, converted, {}, a, "fiveYearsAgo throws: ", ", at model.ts:11")
fiveYearsAgo == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 110, 101, 89, 101, 97, 114, 65, 103, 111>>, converted, {}, a, "oneYearAgo throws: ", ", at model.ts:17")
oneYearAgo == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 97, 100, 84, 101, 109, 112, 108, 97, 116, 101>>, converted, {}, a, "readTemplate throws: ", ", at model.ts:23")
readTemplate == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<121, 101, 97, 114, 76, 97, 98, 101, 108, 77, 97, 116, 99, 104, 101, 115, 67, 111, 117, 110, 116>>, converted.args)
yearLabelMatchesCount == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ fiveYearsAgo
        \/ oneYearAgo
        \/ readTemplate
Spec == /\ Init
        /\ [][Next]_vars
====
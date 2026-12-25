---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 430
Units3 == StringUnits("xpath")
Units9 == StringUnits("length")
Units298 == StringUnits("parse")
Units599 == StringUnits("text")
Units1766 == StringUnits("String")
Units2263 == StringUnits("\")")
Units3963 == StringUnits("evaluateNumber")
Units3966 == StringUnits("evaluateString")
Units4054 == StringUnits("tested")
Units4055 == StringUnits("second")
Units4056 == StringUnits("hasSurrogatePair")
Units4057 == StringUnits("checkStringLength")
Units4058 == StringUnits("checkAsciiLength")
Units4059 == StringUnits("countsSurrogatePairOnce")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4054, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4055, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4056, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_6(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4054, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Assignjclcod4f_7(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4056, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units4060 == StringUnits("fromCodePoint")
Memberjclcod4f_8(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1766, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units4060), TRUE, Empty))
Units4061 == <<4588, 55407, 11, 23>>
Units4062 == StringUnits("String.fromCodePoint")
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4061, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 128512, m |-> <<>>, e |-> 0])>>), Units4062)
Units4063 == StringUnits("ab")
Binaryjclcod4f_10(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units4063)))
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units599, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Binaryjclcod4f_10(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units4064 == StringUnits("string-length(\"")
Binaryjclcod4f_12(s, ctx) ==
  LET r == Ok(s, Str(Units4064)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 1, Units599))
Binaryjclcod4f_13(s, ctx) ==
  LET r == Binaryjclcod4f_12(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units2263)))
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == Binaryjclcod4f_13(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_15(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units298), TRUE, Empty))
Units4065 == <<4588, 55407, 12, 18>>
Units4066 == StringUnits("xpath.parse")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4065, Val(c).f, Val(c).this, Argumentsjclcod4f_14(c.s, ctx), Units4066)
Memberjclcod4f_17(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3963), TRUE, Empty))
Units4067 == <<4588, 55407, 12, 57>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4067, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_18(t.s, ctx)))
Units4068 == StringUnits("substring(\"")
Binaryjclcod4f_20(s, ctx) ==
  LET r == Ok(s, Str(Units4068)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 1, Units599))
Units4069 == StringUnits("\", 2, 1)")
Binaryjclcod4f_21(s, ctx) ==
  LET r == Binaryjclcod4f_20(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units4069)))
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == Binaryjclcod4f_21(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4070 == <<4588, 55407, 13, 33>>
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4070, Val(c).f, Val(c).this, Argumentsjclcod4f_22(c.s, ctx), Units4066)
Memberjclcod4f_25(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3966), TRUE, Empty))
Units4071 == <<4588, 55407, 13, 74>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4071, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4072 == StringUnits("JSON")
Units4073 == StringUnits("stringify")
Memberjclcod4f_28(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4072, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units4073), TRUE, Empty))
Units4074 == <<4588, 55407, 13, 17>>
Units4075 == StringUnits("JSON.stringify")
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4074, Val(c).f, Val(c).this, Argumentsjclcod4f_27(c.s, ctx), Units4075)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4055, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Statementsjclcod4f_31(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_11(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_19(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_30(q4.s, ctx), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_31(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 272>>, naming |-> [naming |-> "static", sfi |-> Units4057, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4057, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_32(l1.s, ctx, Str(Units4057))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4056, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, False))
Declarejclcod4f_36(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units599, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(Units4063))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units4076 == <<4588, 55407, 20, 18>>
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4076, Val(c).f, Val(c).this, Argumentsjclcod4f_14(c.s, ctx), Units4066)
Memberjclcod4f_42(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_41(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3963), TRUE, Empty))
Units4077 == <<4588, 55407, 20, 57>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_42(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4077, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units9, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_43(t.s, ctx)))
Units4078 == <<4588, 55407, 21, 33>>
Calljclcod4f_49(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4078, Val(c).f, Val(c).this, Argumentsjclcod4f_22(c.s, ctx), Units4066)
Memberjclcod4f_50(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_49(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3966), TRUE, Empty))
Units4079 == <<4588, 55407, 21, 74>>
Calljclcod4f_51(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_50(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4079, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_52(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_51(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4080 == <<4588, 55407, 21, 17>>
Calljclcod4f_54(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4080, Val(c).f, Val(c).this, Argumentsjclcod4f_52(c.s, ctx), Units4075)
Assignjclcod4f_55(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4055, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_54(t.s, ctx)))
Statementsjclcod4f_56(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_35(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_36(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_44(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_55(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_56(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 273, 513>>, naming |-> [naming |-> "static", sfi |-> Units4058, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_57(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_58(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4058, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_57(l1.s, ctx, Str(Units4058))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_59(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units4054, TRUE, <<>>))
Binaryjclcod4f_60(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_61(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4055, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(<<34, 97, 34>>)))
Logicaljclcod4f_62(s, ctx) ==
  LET r == Binaryjclcod4f_60(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_61(r.s, ctx)
Binaryjclcod4f_63(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_64(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4055, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(<<34, 98, 34>>)))
Logicaljclcod4f_65(s, ctx) ==
  LET r == Binaryjclcod4f_63(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_64(r.s, ctx)
Conditionaljclcod4f_66(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units4056, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Logicaljclcod4f_62(r.s, ctx) ELSE Logicaljclcod4f_65(r.s, ctx)
Logicaljclcod4f_67(s, ctx) ==
  LET r == Unaryjclcod4f_59(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Conditionaljclcod4f_66(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 514, 622>>, naming |-> [naming |-> "static", sfi |-> Units4059, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_68(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_69(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4059, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_68(l1.s, ctx, Str(Units4059))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_67(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 116, 114, 105, 110, 103, 76, 101, 110, 103, 116, 104>>, converted, {}, a, "checkStringLength throws: ", ", at model.ts:8")
checkStringLength == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 115, 99, 105, 105, 76, 101, 110, 103, 116, 104>>, converted, {}, a, "checkAsciiLength throws: ", ", at model.ts:16")
checkAsciiLength == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 111, 117, 110, 116, 115, 83, 117, 114, 114, 111, 103, 97, 116, 101, 80, 97, 105, 114, 79, 110, 99, 101>>, converted.args)
countsSurrogatePairOnce == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkStringLength
        \/ checkAsciiLength
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 303
Units16 == StringUnits("date")
Units266 == StringUnits("pattern")
Unaryewqf3vpt_49(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units1308 == StringUnits("Number")
Units22 == StringUnits("Date")
Units40 == StringUnits("locale")
Units699 == StringUnits("setUTCFullYear")
Units186 == StringUnits("reference")
Units199 == StringUnits("parse")
Units368 == StringUnits("Q")
Units95 == StringUnits("getTime")
Units957 == StringUnits("QQQ")
Units1326 == StringUnits("format")
Units479 == StringUnits("isNaN")
Membereqs7ameb_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units508), TRUE, Empty))
Units510 == StringUnits("Math.floor")
Units2293 == StringUnits("lt")
Units2294 == StringUnits("tested")
Units2295 == StringUnits("text")
Units2296 == StringUnits("parsedQuarter")
Units2297 == StringUnits("readQuarter")
Units2298 == StringUnits("checkLithuanianQuarter")
Units2299 == StringUnits("checkLithuanianNumericQuarter")
Units2300 == StringUnits("keepsQuarter")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2294, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2295, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2296, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2301 == <<4588, 55407, 10, 21>>
Newjclcod4f_5(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2301, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units22)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units186, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_5(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 2, Units186) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units699), TRUE, Empty))
Units2302 == <<4588, 55407, 11, 13>>
Units2303 == StringUnits("reference.setUTCFullYear")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2302, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2000, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units2303)
Units2304 == <<4588, 55407, 12, 16>>
Newjclcod4f_9(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2304, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units22)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units16, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_9(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_11(s, ctx) ==
  LET r == LocalValue(s, 3, Units16) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units699), TRUE, Empty))
Units2305 == <<4588, 55407, 13, 8>>
Units2306 == StringUnits("date.setUTCFullYear")
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2305, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2023, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 15, m |-> <<>>, e |-> 0])>>), Units2306)
Objectjclcod4f_13(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units40), IdentifierValue(o.s, ctx.lex, Units2293, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units16) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Objectjclcod4f_13(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units2307 == <<4588, 55407, 14, 19>>
Calljclcod4f_15(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1326, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2307, Val(c), Undefined, Argumentsjclcod4f_14(c.s, ctx), Units1326)
Units2308 == StringUnits("written")
Declarejclcod4f_16(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units2308, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_15(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == LocalValue(s, 4, Units2308) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == LocalValue(a2.s, 2, Units186) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Objectjclcod4f_13(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Val(a1), Val(a2), Val(a3), Val(a4)>>)
Units2309 == <<4588, 55407, 15, 16>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units199, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2309, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units199)
Units2310 == StringUnits("back")
Declarejclcod4f_20(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units2310, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_19(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2294, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2295, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 4, Units2308))
Memberjclcod4f_23(s, ctx) ==
  LET r == LocalValue(s, 5, Units2310) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units95), TRUE, Empty))
Units2311 == <<4588, 55407, 18, 37>>
Units2312 == StringUnits("back.getTime")
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2311, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2312)
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_26(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1308, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units479), TRUE, Empty))
Units2313 == <<4588, 55407, 18, 26>>
Units2314 == StringUnits("Number.isNaN")
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_26(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2313, Val(c).f, Val(c).this, Argumentsjclcod4f_25(c.s, ctx), Units2314)
Units2315 == StringUnits("getUTCMonth")
Memberjclcod4f_29(s, ctx) ==
  LET r == LocalValue(s, 5, Units2310) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2315), TRUE, Empty))
Units2316 == <<4588, 55407, 18, 71>>
Units2317 == StringUnits("back.getUTCMonth")
Calljclcod4f_30(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2316, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2317)
Binaryjclcod4f_31(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_30(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == Binaryjclcod4f_31(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2318 == <<4588, 55407, 18, 60>>
Calljclcod4f_34(s, ctx) ==
  LET c == CalleeThen(Membereqs7ameb_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2318, Val(c).f, Val(c).this, Argumentsjclcod4f_32(c.s, ctx), Units510)
Conditionaljclcod4f_35(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Unaryewqf3vpt_49(r.s, ctx) ELSE GetValueThen(Calljclcod4f_34(r.s, ctx))
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2296, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_35(t.s, ctx))
Statementsjclcod4f_37(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_8(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_10(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_12(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_16(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Declarejclcod4f_20(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_21(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Assignjclcod4f_22(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  StatementResult(Assignjclcod4f_36(q8.s, ctx), Val(q8))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_37(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 410>>, naming |-> [naming |-> "static", sfi |-> Units2297, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2297, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units2297))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2319 == <<4588, 55407, 21, 45>>
Calljclcod4f_40(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2297, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2319, Val(c), Undefined, Ok(c.s, <<Str(Units957)>>), Units2297)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 411, 434>>, naming |-> [naming |-> "static", sfi |-> Units2298, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2298, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units2298))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2320 == <<4588, 55407, 23, 52>>
Calljclcod4f_43(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2297, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2320, Val(c), Undefined, Ok(c.s, <<Str(Units368)>>), Units2297)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 435, 456>>, naming |-> [naming |-> "static", sfi |-> Units2299, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2299, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units2299))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_46(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2294, TRUE, <<>>))
Binaryjclcod4f_47(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2296, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_48(s, ctx) ==
  LET r == Unaryjclcod4f_46(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_47(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 457, 492>>, naming |-> [naming |-> "static", sfi |-> Units2300, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_49(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2300, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_49(l1.s, ctx, Str(Units2300))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_40(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_43(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_48(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 76, 105, 116, 104, 117, 97, 110, 105, 97, 110, 81, 117, 97, 114, 116, 101, 114>>, converted, {}, a, "checkLithuanianQuarter throws: ", ", at model.ts:21")
checkLithuanianQuarter == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 76, 105, 116, 104, 117, 97, 110, 105, 97, 110, 78, 117, 109, 101, 114, 105, 99, 81, 117, 97, 114, 116, 101, 114>>, converted, {}, a, "checkLithuanianNumericQuarter throws: ", ", at model.ts:23")
checkLithuanianNumericQuarter == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 81, 117, 97, 114, 116, 101, 114>>, converted.args)
keepsQuarter == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkLithuanianQuarter
        \/ checkLithuanianNumericQuarter
Spec == /\ Init
        /\ [][Next]_vars
====
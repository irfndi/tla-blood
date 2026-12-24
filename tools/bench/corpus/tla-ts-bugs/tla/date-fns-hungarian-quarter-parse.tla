---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 300
Units16 == StringUnits("date")
Units1328 == StringUnits("format")
Units266 == StringUnits("pattern")
Units217 == StringUnits("month")
Unaryewqf3vpt_49(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units1310 == StringUnits("Number")
Units22 == StringUnits("Date")
Units40 == StringUnits("locale")
Units699 == StringUnits("setUTCFullYear")
Units186 == StringUnits("reference")
Units199 == StringUnits("parse")
Units95 == StringUnits("getTime")
Units911 == StringUnits("qqq")
Units957 == StringUnits("QQQ")
Units479 == StringUnits("isNaN")
Membereqs7ameb_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units508), TRUE, Empty))
Units510 == StringUnits("Math.floor")
Units2272 == StringUnits("hu")
Units2273 == StringUnits("tested")
Units2274 == StringUnits("usedPattern")
Units2275 == StringUnits("parsedQuarter")
Units2276 == StringUnits("readQuarter")
Units2277 == StringUnits("checkHungarianQuarter")
Units2278 == StringUnits("checkHungarianStandaloneQuarter")
Units2279 == StringUnits("keepsQuarter")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2273, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2274, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2275, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2280 == <<4588, 55407, 10, 21>>
Newjclcod4f_5(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2280, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units22)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units186, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_5(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 3, Units186) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units699), TRUE, Empty))
Units2281 == <<4588, 55407, 11, 13>>
Units2282 == StringUnits("reference.setUTCFullYear")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2281, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2000, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units2282)
Units2283 == <<4588, 55407, 12, 16>>
Newjclcod4f_9(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2283, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units22)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units16, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_9(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_11(s, ctx) ==
  LET a2 == LocalValue(s, 2, Units217) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2023, m |-> <<>>, e |-> 0]), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 15, m |-> <<>>, e |-> 0])>>)
Memberjclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 4, Units16) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units699), TRUE, Empty))
Units2284 == <<4588, 55407, 13, 8>>
Units2285 == StringUnits("date.setUTCFullYear")
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2284, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx), Units2285)
Objectjclcod4f_14(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units40), IdentifierValue(o.s, ctx.lex, Units2272, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == LocalValue(s, 4, Units16) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Objectjclcod4f_14(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units2286 == <<4588, 55407, 14, 19>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1328, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2286, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units1328)
Units2287 == StringUnits("written")
Declarejclcod4f_17(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units2287, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_16(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_19(s, ctx) ==
  LET a1 == LocalValue(s, 5, Units2287) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == LocalValue(a2.s, 3, Units186) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Objectjclcod4f_14(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Val(a1), Val(a2), Val(a3), Val(a4)>>)
Units2288 == <<4588, 55407, 15, 16>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units199, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2288, Val(c), Undefined, Argumentsjclcod4f_19(c.s, ctx), Units199)
Units2289 == StringUnits("back")
Declarejclcod4f_21(s, ctx) ==
  LET l1 == Ok(s, LocalReference(6, TRUE, Units2289, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_20(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2273, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2274, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units266))
Memberjclcod4f_24(s, ctx) ==
  LET r == LocalValue(s, 6, Units2289) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units95), TRUE, Empty))
Units2290 == <<4588, 55407, 18, 37>>
Units2291 == StringUnits("back.getTime")
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_24(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2290, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2291)
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_27(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1310, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units479), TRUE, Empty))
Units2292 == <<4588, 55407, 18, 26>>
Units2293 == StringUnits("Number.isNaN")
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2292, Val(c).f, Val(c).this, Argumentsjclcod4f_26(c.s, ctx), Units2293)
Units2294 == StringUnits("getUTCMonth")
Memberjclcod4f_30(s, ctx) ==
  LET r == LocalValue(s, 6, Units2289) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2294), TRUE, Empty))
Units2295 == <<4588, 55407, 18, 71>>
Units2296 == StringUnits("back.getUTCMonth")
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2295, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2296)
Binaryjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == Binaryjclcod4f_32(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2297 == <<4588, 55407, 18, 60>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Membereqs7ameb_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2297, Val(c).f, Val(c).this, Argumentsjclcod4f_33(c.s, ctx), Units510)
Conditionaljclcod4f_36(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Unaryewqf3vpt_49(r.s, ctx) ELSE GetValueThen(Calljclcod4f_35(r.s, ctx))
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2275, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_36(t.s, ctx))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_8(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_10(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_13(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_17(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Declarejclcod4f_21(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_22(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Assignjclcod4f_23(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  StatementResult(Assignjclcod4f_37(q8.s, ctx), Val(q8))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_38(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 436>>, naming |-> [naming |-> "static", sfi |-> Units2276, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2276, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units2276))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2298 == <<4588, 55407, 21, 44>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2276, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2298, Val(c), Undefined, Ok(c.s, <<Str(Units957), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units2276)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 437, 463>>, naming |-> [naming |-> "static", sfi |-> Units2277, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2277, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units2277))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2299 == <<4588, 55407, 23, 54>>
Calljclcod4f_44(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2276, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2299, Val(c), Undefined, Ok(c.s, <<Str(Units911), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units2276)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 464, 490>>, naming |-> [naming |-> "static", sfi |-> Units2278, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2278, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units2278))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_47(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2273, TRUE, <<>>))
Binaryjclcod4f_48(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2275, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_49(s, ctx) ==
  LET r == Unaryjclcod4f_47(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_48(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 491, 526>>, naming |-> [naming |-> "static", sfi |-> Units2279, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2279, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units2279))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_41(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_44(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_49(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 72, 117, 110, 103, 97, 114, 105, 97, 110, 81, 117, 97, 114, 116, 101, 114>>, converted, {}, a, "checkHungarianQuarter throws: ", ", at model.ts:21")
checkHungarianQuarter == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 72, 117, 110, 103, 97, 114, 105, 97, 110, 83, 116, 97, 110, 100, 97, 108, 111, 110, 101, 81, 117, 97, 114, 116, 101, 114>>, converted, {}, a, "checkHungarianStandaloneQuarter throws: ", ", at model.ts:23")
checkHungarianStandaloneQuarter == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 81, 117, 97, 114, 116, 101, 114>>, converted.args)
keepsQuarter == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkHungarianQuarter
        \/ checkHungarianStandaloneQuarter
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 299
Units16 == StringUnits("date")
Units266 == StringUnits("pattern")
Units217 == StringUnits("month")
Unaryewqf3vpt_49(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units1309 == StringUnits("Number")
Units22 == StringUnits("Date")
Units40 == StringUnits("locale")
Units699 == StringUnits("setUTCFullYear")
Units186 == StringUnits("reference")
Units199 == StringUnits("parse")
Units95 == StringUnits("getTime")
Units955 == StringUnits("QQQQ")
Units957 == StringUnits("QQQ")
Units1327 == StringUnits("format")
Units479 == StringUnits("isNaN")
Membereqs7ameb_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units508), TRUE, Empty))
Units510 == StringUnits("Math.floor")
Units2246 == StringUnits("az")
Units2247 == StringUnits("tested")
Units2248 == StringUnits("usedPattern")
Units2249 == StringUnits("parsedQuarter")
Units2250 == StringUnits("readQuarter")
Units2251 == StringUnits("checkAzerbaijaniQuarter")
Units2252 == StringUnits("checkAzerbaijaniAbbreviatedQuarter")
Units2253 == StringUnits("keepsQuarter")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2247, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2248, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2249, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2254 == <<4588, 55407, 10, 21>>
Newjclcod4f_5(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2254, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units22)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units186, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_5(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 3, Units186) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units699), TRUE, Empty))
Units2255 == <<4588, 55407, 11, 13>>
Units2256 == StringUnits("reference.setUTCFullYear")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2255, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2000, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units2256)
Units2257 == <<4588, 55407, 12, 16>>
Newjclcod4f_9(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2257, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units22)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units16, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_9(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_11(s, ctx) ==
  LET a2 == LocalValue(s, 2, Units217) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2023, m |-> <<>>, e |-> 0]), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 15, m |-> <<>>, e |-> 0])>>)
Memberjclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 4, Units16) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units699), TRUE, Empty))
Units2258 == <<4588, 55407, 13, 8>>
Units2259 == StringUnits("date.setUTCFullYear")
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2258, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx), Units2259)
Objectjclcod4f_14(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units40), IdentifierValue(o.s, ctx.lex, Units2246, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == LocalValue(s, 4, Units16) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Objectjclcod4f_14(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units2260 == <<4588, 55407, 14, 19>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1327, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2260, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units1327)
Units2261 == StringUnits("written")
Declarejclcod4f_17(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units2261, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_16(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_19(s, ctx) ==
  LET a1 == LocalValue(s, 5, Units2261) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == LocalValue(a2.s, 3, Units186) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Objectjclcod4f_14(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Val(a1), Val(a2), Val(a3), Val(a4)>>)
Units2262 == <<4588, 55407, 15, 16>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units199, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2262, Val(c), Undefined, Argumentsjclcod4f_19(c.s, ctx), Units199)
Units2263 == StringUnits("back")
Declarejclcod4f_21(s, ctx) ==
  LET l1 == Ok(s, LocalReference(6, TRUE, Units2263, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_20(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2247, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2248, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units266))
Memberjclcod4f_24(s, ctx) ==
  LET r == LocalValue(s, 6, Units2263) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units95), TRUE, Empty))
Units2264 == <<4588, 55407, 18, 37>>
Units2265 == StringUnits("back.getTime")
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_24(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2264, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2265)
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_27(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1309, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units479), TRUE, Empty))
Units2266 == <<4588, 55407, 18, 26>>
Units2267 == StringUnits("Number.isNaN")
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2266, Val(c).f, Val(c).this, Argumentsjclcod4f_26(c.s, ctx), Units2267)
Units2268 == StringUnits("getUTCMonth")
Memberjclcod4f_30(s, ctx) ==
  LET r == LocalValue(s, 6, Units2263) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2268), TRUE, Empty))
Units2269 == <<4588, 55407, 18, 71>>
Units2270 == StringUnits("back.getUTCMonth")
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2269, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2270)
Binaryjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == Binaryjclcod4f_32(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2271 == <<4588, 55407, 18, 60>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Membereqs7ameb_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2271, Val(c).f, Val(c).this, Argumentsjclcod4f_33(c.s, ctx), Units510)
Conditionaljclcod4f_36(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Unaryewqf3vpt_49(r.s, ctx) ELSE GetValueThen(Calljclcod4f_35(r.s, ctx))
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2249, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_36(t.s, ctx))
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
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 436>>, naming |-> [naming |-> "static", sfi |-> Units2250, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2250, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units2250))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2272 == <<4588, 55407, 21, 46>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2250, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2272, Val(c), Undefined, Ok(c.s, <<Str(Units955), Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0])>>), Units2250)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 437, 464>>, naming |-> [naming |-> "static", sfi |-> Units2251, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2251, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units2251))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2273 == <<4588, 55407, 23, 57>>
Calljclcod4f_44(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2250, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2273, Val(c), Undefined, Ok(c.s, <<Str(Units957), Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0])>>), Units2250)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 465, 491>>, naming |-> [naming |-> "static", sfi |-> Units2252, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2252, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units2252))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_47(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2247, TRUE, <<>>))
Binaryjclcod4f_48(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2249, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_49(s, ctx) ==
  LET r == Unaryjclcod4f_47(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_48(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 492, 527>>, naming |-> [naming |-> "static", sfi |-> Units2253, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2253, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units2253))) IN IF IsAbrupt(d1) THEN d1 ELSE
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
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 122, 101, 114, 98, 97, 105, 106, 97, 110, 105, 81, 117, 97, 114, 116, 101, 114>>, converted, {}, a, "checkAzerbaijaniQuarter throws: ", ", at model.ts:21")
checkAzerbaijaniQuarter == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 122, 101, 114, 98, 97, 105, 106, 97, 110, 105, 65, 98, 98, 114, 101, 118, 105, 97, 116, 101, 100, 81, 117, 97, 114, 116, 101, 114>>, converted, {}, a, "checkAzerbaijaniAbbreviatedQuarter throws: ", ", at model.ts:23")
checkAzerbaijaniAbbreviatedQuarter == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 81, 117, 97, 114, 116, 101, 114>>, converted.args)
keepsQuarter == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkAzerbaijaniQuarter
        \/ checkAzerbaijaniAbbreviatedQuarter
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 300
Units266 == StringUnits("pattern")
Units1329 == StringUnits("format")
Units22 == StringUnits("Date")
Units16 == StringUnits("date")
Member2dhw8hax_19(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(<<85, 84, 67>>), TRUE, Empty))
Units695 == StringUnits("Date.UTC")
Units55 == StringUnits("day")
Units479 == StringUnits("isNaN")
Units186 == StringUnits("reference")
Unarydbsteh3y_49(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units199 == StringUnits("parse")
Units40 == StringUnits("locale")
Units673 == StringUnits("EEEE")
Units2126 == StringUnits("subota")
Units1311 == StringUnits("Number")
Units95 == StringUnits("getTime")
Units2243 == StringUnits("srLatn")
Units2245 == StringUnits("tested")
Units2246 == StringUnits("text")
Units2247 == StringUnits("parsedDay")
Units2248 == StringUnits("matchesDate")
Units2249 == StringUnits("readWeekday")
Units2250 == StringUnits("parseSaturday")
Units2251 == StringUnits("parseSaturdayWithDate")
Units2252 == StringUnits("readsSaturday")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2245, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2246, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2247, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2248, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2253 == <<4588, 55407, 11, 35>>
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Member2dhw8hax_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2253, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2000, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0])>>), Units695)
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2254 == <<4588, 55407, 11, 21>>
Newjclcod4f_9(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2254, Val(r), Argumentsjclcod4f_8(r.s, ctx), Units22)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units186, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_9(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_11(s, ctx) ==
  LET a3 == LocalValue(s, 2, Units55) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2023, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a3), Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0])>>)
Units2255 == <<4588, 55407, 12, 30>>
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Member2dhw8hax_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2255, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx), Units695)
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2256 == <<4588, 55407, 12, 16>>
Newjclcod4f_15(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2256, Val(r), Argumentsjclcod4f_14(r.s, ctx), Units22)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == Ok(s, LocalReference(6, TRUE, Units16, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_15(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_17(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units40), IdentifierValue(o.s, ctx.lex, Units2243, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == LocalValue(s, 6, Units16) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Objectjclcod4f_17(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units2257 == <<4588, 55407, 13, 19>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1329, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2257, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units1329)
Units2258 == StringUnits("written")
Declarejclcod4f_20(s, ctx) ==
  LET l1 == Ok(s, LocalReference(7, TRUE, Units2258, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_19(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == LocalValue(s, 7, Units2258) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == LocalValue(a2.s, 5, Units186) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Objectjclcod4f_17(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Val(a1), Val(a2), Val(a3), Val(a4)>>)
Units2259 == <<4588, 55407, 14, 16>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units199, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2259, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units199)
Units2260 == StringUnits("back")
Declarejclcod4f_24(s, ctx) ==
  LET l1 == Ok(s, LocalReference(8, TRUE, Units2260, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_23(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2245, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units2261 == StringUnits("expectedText")
Binaryjclcod4f_26(s, ctx) ==
  LET r == LocalValue(s, 7, Units2258) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", LocalValue(r.s, 3, Units2261))
Memberjclcod4f_27(s, ctx) ==
  LET r == LocalValue(s, 8, Units2260) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units95), TRUE, Empty))
Units2262 == <<4588, 55407, 16, 50>>
Units2263 == StringUnits("back.getTime")
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2262, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2263)
Units2264 == StringUnits("expectedTime")
Binaryjclcod4f_29(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", LocalValue(r.s, 4, Units2264))
Logicaljclcod4f_30(s, ctx) ==
  LET r == Binaryjclcod4f_26(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_29(r.s, ctx)
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2248, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Logicaljclcod4f_30(t.s, ctx))
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2246, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 7, Units2258))
Units2265 == <<4588, 55407, 18, 33>>
Calljclcod4f_34(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2265, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2263)
Argumentsjclcod4f_35(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_34(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1311, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units479), TRUE, Empty))
Units2266 == <<4588, 55407, 18, 22>>
Units2267 == StringUnits("Number.isNaN")
Calljclcod4f_37(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_36(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2266, Val(c).f, Val(c).this, Argumentsjclcod4f_35(c.s, ctx), Units2267)
Units2268 == StringUnits("getUTCDay")
Memberjclcod4f_39(s, ctx) ==
  LET r == LocalValue(s, 8, Units2260) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2268), TRUE, Empty))
Units2269 == <<4588, 55407, 18, 56>>
Units2270 == StringUnits("back.getUTCDay")
Calljclcod4f_40(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_39(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2269, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2270)
Conditionaljclcod4f_41(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_37(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Unarydbsteh3y_49(r.s, ctx) ELSE GetValueThen(Calljclcod4f_40(r.s, ctx))
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2247, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_41(t.s, ctx))
Statementsjclcod4f_43(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_10(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_16(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_20(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_24(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_25(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_31(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_32(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  StatementResult(Assignjclcod4f_42(q7.s, ctx), Val(q7))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_43(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 4, sourceText |-> <<300734575, 1, 502>>, naming |-> [naming |-> "static", sfi |-> Units2249, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2249, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units2249))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2271 == <<4588, 55407, 22, 41>>
Calljclcod4f_47(s, ctx) ==
  LET c == CalleeThen(Member2dhw8hax_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2271, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2000, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units695)
Argumentsjclcod4f_48(s, ctx) ==
  LET a4 == GetValueThen(Calljclcod4f_47(s, ctx)) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units673), Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0]), Str(Units2126), Val(a4)>>)
Units2272 == <<4588, 55407, 22, 3>>
Calljclcod4f_49(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2249, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2272, Val(c), Undefined, Argumentsjclcod4f_48(c.s, ctx), Units2249)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 503, 564>>, naming |-> [naming |-> "static", sfi |-> Units2250, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2250, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units2250))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2273 == <<4588, 55407, 25, 63>>
Calljclcod4f_53(s, ctx) ==
  LET c == CalleeThen(Member2dhw8hax_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2273, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2023, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0])>>), Units695)
Units2274 == StringUnits("EEEE yyyy-MM-dd")
Units2275 == StringUnits("subota 2023-01-07")
Argumentsjclcod4f_54(s, ctx) ==
  LET a4 == GetValueThen(Calljclcod4f_53(s, ctx)) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units2274), Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0]), Str(Units2275), Val(a4)>>)
Units2276 == <<4588, 55407, 25, 3>>
Calljclcod4f_55(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2249, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2276, Val(c), Undefined, Argumentsjclcod4f_54(c.s, ctx), Units2249)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 565, 648>>, naming |-> [naming |-> "static", sfi |-> Units2251, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_56(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_57(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2251, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_56(l1.s, ctx, Str(Units2251))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_58(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2245, TRUE, <<>>))
Binaryjclcod4f_59(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2247, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_60(s, ctx) ==
  LET r == Binaryjclcod4f_59(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE IdentifierValue(r.s, ctx.lex, Units2248, TRUE, <<>>)
Logicaljclcod4f_61(s, ctx) ==
  LET r == Unaryjclcod4f_58(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_60(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 649, 697>>, naming |-> [naming |-> "static", sfi |-> Units2252, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2252, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units2252))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Arg(args, 3), Arg(args, 4), Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_49(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_55(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_61(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 97, 114, 115, 101, 83, 97, 116, 117, 114, 100, 97, 121>>, converted, {}, a, "parseSaturday throws: ", ", at model.ts:21")
parseSaturday == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 97, 114, 115, 101, 83, 97, 116, 117, 114, 100, 97, 121, 87, 105, 116, 104, 68, 97, 116, 101>>, converted, {}, a, "parseSaturdayWithDate throws: ", ", at model.ts:24")
parseSaturdayWithDate == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 97, 100, 115, 83, 97, 116, 117, 114, 100, 97, 121>>, converted.args)
readsSaturday == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ parseSaturday
        \/ parseSaturdayWithDate
Spec == /\ Init
        /\ [][Next]_vars
====
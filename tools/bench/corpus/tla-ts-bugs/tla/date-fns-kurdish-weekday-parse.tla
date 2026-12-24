---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 298
Units266 == StringUnits("pattern")
Units1324 == StringUnits("format")
Units22 == StringUnits("Date")
Units16 == StringUnits("date")
Member2dhw8hax_19(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(<<85, 84, 67>>), TRUE, Empty))
Units695 == StringUnits("Date.UTC")
Units699 == StringUnits("setUTCFullYear")
Units55 == StringUnits("day")
Units2154 == <<1662, 1742, 1606, 1580, 32, 1588, 1749, 1605, 1749>>
Units479 == StringUnits("isNaN")
Units186 == StringUnits("reference")
Unarydbsteh3y_49(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units199 == StringUnits("parse")
Units40 == StringUnits("locale")
Units673 == StringUnits("EEEE")
Units1306 == StringUnits("Number")
Units2217 == StringUnits("ckb")
Units95 == StringUnits("getTime")
Units2218 == StringUnits("tested")
Units2219 == StringUnits("usedPattern")
Units2220 == StringUnits("parsedValue")
Units2221 == StringUnits("matchesDate")
Units2222 == StringUnits("readWeekday")
Units2223 == StringUnits("checkKurdishWeekday")
Units2224 == StringUnits("checkKurdishDate")
Units2225 == StringUnits("keepsWeekday")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2218, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2219, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2220, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2221, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2226 == <<4588, 55407, 11, 21>>
Newjclcod4f_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2226, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units22)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units186, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_6(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_8(s, ctx) ==
  LET r == LocalValue(s, 5, Units186) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units699), TRUE, Empty))
Units2227 == <<4588, 55407, 12, 13>>
Units2228 == StringUnits("reference.setUTCFullYear")
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2227, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2000, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units2228)
Units2229 == <<4588, 55407, 13, 16>>
Newjclcod4f_10(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2229, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units22)
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(6, TRUE, Units16, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_10(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_12(s, ctx) ==
  LET a3 == LocalValue(s, 2, Units55) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2023, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a3)>>)
Memberjclcod4f_13(s, ctx) ==
  LET r == LocalValue(s, 6, Units16) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units699), TRUE, Empty))
Units2230 == <<4588, 55407, 14, 8>>
Units2231 == StringUnits("date.setUTCFullYear")
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2230, Val(c).f, Val(c).this, Argumentsjclcod4f_12(c.s, ctx), Units2231)
Objectjclcod4f_15(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units40), IdentifierValue(o.s, ctx.lex, Units2217, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == LocalValue(s, 6, Units16) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Objectjclcod4f_15(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units2232 == <<4588, 55407, 15, 19>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1324, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2232, Val(c), Undefined, Argumentsjclcod4f_16(c.s, ctx), Units1324)
Units2233 == StringUnits("written")
Declarejclcod4f_18(s, ctx) ==
  LET l1 == Ok(s, LocalReference(7, TRUE, Units2233, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_17(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == LocalValue(s, 7, Units2233) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == LocalValue(a2.s, 5, Units186) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Objectjclcod4f_15(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Val(a1), Val(a2), Val(a3), Val(a4)>>)
Units2234 == <<4588, 55407, 16, 16>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units199, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2234, Val(c), Undefined, Argumentsjclcod4f_20(c.s, ctx), Units199)
Units2235 == StringUnits("back")
Declarejclcod4f_22(s, ctx) ==
  LET l1 == Ok(s, LocalReference(8, TRUE, Units2235, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_21(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2218, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units2236 == StringUnits("expectedText")
Binaryjclcod4f_24(s, ctx) ==
  LET r == LocalValue(s, 7, Units2233) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", LocalValue(r.s, 3, Units2236))
Memberjclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 8, Units2235) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units95), TRUE, Empty))
Units2237 == <<4588, 55407, 18, 50>>
Units2238 == StringUnits("back.getTime")
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2237, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2238)
Units2239 == StringUnits("expectedTime")
Binaryjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", LocalValue(r.s, 4, Units2239))
Logicaljclcod4f_28(s, ctx) ==
  LET r == Binaryjclcod4f_24(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_27(r.s, ctx)
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2221, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Logicaljclcod4f_28(t.s, ctx))
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2219, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units266))
Units2240 == <<4588, 55407, 20, 35>>
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2240, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2238)
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_32(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_34(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1306, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units479), TRUE, Empty))
Units2241 == <<4588, 55407, 20, 24>>
Units2242 == StringUnits("Number.isNaN")
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2241, Val(c).f, Val(c).this, Argumentsjclcod4f_33(c.s, ctx), Units2242)
Units2243 == StringUnits("getUTCDay")
Memberjclcod4f_37(s, ctx) ==
  LET r == LocalValue(s, 8, Units2235) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2243), TRUE, Empty))
Units2244 == <<4588, 55407, 20, 58>>
Units2245 == StringUnits("back.getUTCDay")
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2244, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2245)
Conditionaljclcod4f_39(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Unarydbsteh3y_49(r.s, ctx) ELSE GetValueThen(Calljclcod4f_38(r.s, ctx))
Assignjclcod4f_40(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2220, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_39(t.s, ctx))
Statementsjclcod4f_41(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_7(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_9(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_11(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_14(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_18(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Declarejclcod4f_22(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_23(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Assignjclcod4f_29(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  LET q9 == StatementResult(Assignjclcod4f_30(q8.s, ctx), Val(q8)) IN IF IsAbrupt(q9) THEN q9 ELSE
  StatementResult(Assignjclcod4f_40(q9.s, ctx), Val(q9))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_41(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 4, sourceText |-> <<300734575, 1, 534>>, naming |-> [naming |-> "static", sfi |-> Units2222, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2222, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units2222))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2246 == <<4588, 55407, 24, 44>>
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Member2dhw8hax_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2246, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1999, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 11, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0])>>), Units695)
Argumentsjclcod4f_46(s, ctx) ==
  LET a4 == GetValueThen(Calljclcod4f_45(s, ctx)) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units673), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Str(Units2154), Val(a4)>>)
Units2247 == <<4588, 55407, 24, 3>>
Calljclcod4f_47(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2222, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2247, Val(c), Undefined, Argumentsjclcod4f_46(c.s, ctx), Units2222)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 535, 601>>, naming |-> [naming |-> "static", sfi |-> Units2223, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2223, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units2223))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2248 == <<4588, 55407, 27, 66>>
Calljclcod4f_51(s, ctx) ==
  LET c == CalleeThen(Member2dhw8hax_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2248, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2023, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0])>>), Units695)
Units2249 == StringUnits("EEEE yyyy-MM-dd")
Units2250 == <<1662, 1742, 1606, 1580, 32, 1588, 1749, 1605, 1749, 32, 50, 48, 50, 51, 45, 48, 49, 45, 48, 53>>
Argumentsjclcod4f_52(s, ctx) ==
  LET a4 == GetValueThen(Calljclcod4f_51(s, ctx)) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Str(Units2249), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Str(Units2250), Val(a4)>>)
Units2251 == <<4588, 55407, 27, 3>>
Calljclcod4f_53(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2222, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2251, Val(c), Undefined, Argumentsjclcod4f_52(c.s, ctx), Units2222)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 602, 688>>, naming |-> [naming |-> "static", sfi |-> Units2224, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_54(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_55(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2224, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_54(l1.s, ctx, Str(Units2224))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_56(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2218, TRUE, <<>>))
Binaryjclcod4f_57(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2220, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_58(s, ctx) ==
  LET r == Binaryjclcod4f_57(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE IdentifierValue(r.s, ctx.lex, Units2221, TRUE, <<>>)
Logicaljclcod4f_59(s, ctx) ==
  LET r == Unaryjclcod4f_56(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_58(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 689, 739>>, naming |-> [naming |-> "static", sfi |-> Units2225, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_60(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_61(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2225, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_60(l1.s, ctx, Str(Units2225))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Arg(args, 3), Arg(args, 4), Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_47(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_53(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_59(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 75, 117, 114, 100, 105, 115, 104, 87, 101, 101, 107, 100, 97, 121>>, converted, {}, a, "checkKurdishWeekday throws: ", ", at model.ts:23")
checkKurdishWeekday == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 75, 117, 114, 100, 105, 115, 104, 68, 97, 116, 101>>, converted, {}, a, "checkKurdishDate throws: ", ", at model.ts:26")
checkKurdishDate == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 87, 101, 101, 107, 100, 97, 121>>, converted.args)
keepsWeekday == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkKurdishWeekday
        \/ checkKurdishDate
Spec == /\ Init
        /\ [][Next]_vars
====
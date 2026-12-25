---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 298
Units16 == StringUnits("date")
Units266 == StringUnits("pattern")
Unaryewqf3vpt_49(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units22 == StringUnits("Date")
Units40 == StringUnits("locale")
Units699 == StringUnits("setUTCFullYear")
Units186 == StringUnits("reference")
Units199 == StringUnits("parse")
Units95 == StringUnits("getTime")
Units858 == StringUnits("MMMM")
Units862 == StringUnits("MM")
Units1307 == StringUnits("Number")
Units1325 == StringUnits("format")
Units479 == StringUnits("isNaN")
Units2208 == StringUnits("hy")
Units2209 == StringUnits("tested")
Units2210 == StringUnits("usedPattern")
Units2211 == StringUnits("parsedMonth")
Units2212 == StringUnits("readMonth")
Units2213 == StringUnits("checkArmenianMonth")
Units2214 == StringUnits("checkArmenianNumericMonth")
Units2215 == StringUnits("keepsMonth")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2209, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2210, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2211, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2216 == <<4588, 55407, 10, 21>>
Newjclcod4f_5(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2216, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units22)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units186, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_5(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_7(s, ctx) ==
  LET r == LocalValue(s, 2, Units186) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units699), TRUE, Empty))
Units2217 == <<4588, 55407, 11, 13>>
Units2218 == StringUnits("reference.setUTCFullYear")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2217, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2000, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units2218)
Units2219 == <<4588, 55407, 12, 16>>
Newjclcod4f_9(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units22, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units2219, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units22)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units16, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_9(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_11(s, ctx) ==
  LET r == LocalValue(s, 3, Units16) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units699), TRUE, Empty))
Units2220 == <<4588, 55407, 13, 8>>
Units2221 == StringUnits("date.setUTCFullYear")
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2220, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2023, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 15, m |-> <<>>, e |-> 0])>>), Units2221)
Objectjclcod4f_13(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units40), IdentifierValue(o.s, ctx.lex, Units2208, TRUE, <<>>)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units16) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Objectjclcod4f_13(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units2222 == <<4588, 55407, 14, 19>>
Calljclcod4f_15(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1325, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2222, Val(c), Undefined, Argumentsjclcod4f_14(c.s, ctx), Units1325)
Units2223 == StringUnits("written")
Declarejclcod4f_16(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units2223, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_15(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == LocalValue(s, 4, Units2223) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 1, Units266) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == LocalValue(a2.s, 2, Units186) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Objectjclcod4f_13(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Val(a1), Val(a2), Val(a3), Val(a4)>>)
Units2224 == <<4588, 55407, 15, 16>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units199, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2224, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units199)
Units2225 == StringUnits("back")
Declarejclcod4f_20(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units2225, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_19(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2209, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2210, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units266))
Memberjclcod4f_23(s, ctx) ==
  LET r == LocalValue(s, 5, Units2225) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units95), TRUE, Empty))
Units2226 == <<4588, 55407, 18, 35>>
Units2227 == StringUnits("back.getTime")
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2226, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2227)
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_26(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1307, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units479), TRUE, Empty))
Units2228 == <<4588, 55407, 18, 24>>
Units2229 == StringUnits("Number.isNaN")
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_26(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2228, Val(c).f, Val(c).this, Argumentsjclcod4f_25(c.s, ctx), Units2229)
Units2230 == StringUnits("getUTCMonth")
Memberjclcod4f_29(s, ctx) ==
  LET r == LocalValue(s, 5, Units2225) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2230), TRUE, Empty))
Units2231 == <<4588, 55407, 18, 58>>
Units2232 == StringUnits("back.getUTCMonth")
Calljclcod4f_30(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2231, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2232)
Conditionaljclcod4f_31(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Unaryewqf3vpt_49(r.s, ctx) ELSE GetValueThen(Calljclcod4f_30(r.s, ctx))
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2211, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_31(t.s, ctx))
Statementsjclcod4f_33(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_8(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_10(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_12(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_16(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Declarejclcod4f_20(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_21(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(Assignjclcod4f_22(q7.s, ctx), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  StatementResult(Assignjclcod4f_32(q8.s, ctx), Val(q8))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_33(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 399>>, naming |-> [naming |-> "static", sfi |-> Units2212, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2212, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units2212))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2233 == <<4588, 55407, 21, 41>>
Calljclcod4f_36(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2212, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2233, Val(c), Undefined, Ok(c.s, <<Str(Units858)>>), Units2212)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 400, 422>>, naming |-> [naming |-> "static", sfi |-> Units2213, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_37(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_38(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2213, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_37(l1.s, ctx, Str(Units2213))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2234 == <<4588, 55407, 23, 48>>
Calljclcod4f_39(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2212, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2234, Val(c), Undefined, Ok(c.s, <<Str(Units862)>>), Units2212)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 423, 443>>, naming |-> [naming |-> "static", sfi |-> Units2214, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2214, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_40(l1.s, ctx, Str(Units2214))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_42(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2209, TRUE, <<>>))
Binaryjclcod4f_43(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2211, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_44(s, ctx) ==
  LET r == Unaryjclcod4f_42(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_43(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 444, 477>>, naming |-> [naming |-> "static", sfi |-> Units2215, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2215, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units2215))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_36(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_39(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_44(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 114, 109, 101, 110, 105, 97, 110, 77, 111, 110, 116, 104>>, converted, {}, a, "checkArmenianMonth throws: ", ", at model.ts:21")
checkArmenianMonth == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 65, 114, 109, 101, 110, 105, 97, 110, 78, 117, 109, 101, 114, 105, 99, 77, 111, 110, 116, 104>>, converted, {}, a, "checkArmenianNumericMonth throws: ", ", at model.ts:23")
checkArmenianNumericMonth == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 77, 111, 110, 116, 104>>, converted.args)
keepsMonth == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkArmenianMonth
        \/ checkArmenianNumericMonth
Spec == /\ Init
        /\ [][Next]_vars
====
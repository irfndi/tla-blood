---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 205
Units182 == StringUnits("symbol")
Units779 == StringUnits("parseRomanNumeral")
Units781 == StringUnits("tryParseRomanNumeral")
Units789 == StringUnits("formatRomanNumeral")
Units2135 == StringUnits("tested")
Units2136 == StringUnits("result")
Units2137 == StringUnits("expected")
Units2138 == StringUnits("readSavedChord")
Units2139 == StringUnits("readAlias")
Units2140 == StringUnits("keepsChordSymbol")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2135, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2136, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2137, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2135, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units2141 == <<4588, 55407, 9, 59>>
Units2142 == StringUnits("ii69/V")
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units779, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2141, Val(c), Undefined, Ok(c.s, <<Str(Units2142)>>), Units779)
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2143 == <<4588, 55407, 9, 40>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units789, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2143, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units789)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2144 == <<4588, 55407, 9, 19>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units781, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2144, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units781)
Optionaljclcod4f_11(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF IsNullish(Val(r)) THEN Abrupt(r.s, Completion("nullish", Undefined, Empty)) ELSE r
MemberValuejclcod4f_12(s, ctx, pos) ==
  LET r == Optionaljclcod4f_11(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units182), pos)
Units2145 == <<4588, 55407, 9, 90>>
Chainjclcod4f_13(s, ctx) ==
  LET r == MemberValuejclcod4f_12(s, ctx, Units2145) IN IF r.c.type = "nullish" THEN Ok(r.s, Undefined) ELSE r
Logicaljclcod4f_14(s, ctx) ==
  LET r == Chainjclcod4f_13(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~IsNullish(Val(r)) THEN r ELSE Ok(r.s, Null)
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == Logicaljclcod4f_14(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2146 == StringUnits("String")
Units2147 == <<4588, 55407, 9, 12>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2146, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2147, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units2146)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2136, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_16(t.s, ctx)))
Units2148 == StringUnits("ii6/9/V")
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2137, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units2148)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_17(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 156>>, naming |-> [naming |-> "static", sfi |-> Units2138, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2138, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units2138))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2149 == <<4588, 55407, 15, 19>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units781, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2149, Val(c), Undefined, Ok(c.s, <<Str(Units2142)>>), Units781)
Optionaljclcod4f_24(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_23(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF IsNullish(Val(r)) THEN Abrupt(r.s, Completion("nullish", Undefined, Empty)) ELSE r
MemberValuejclcod4f_25(s, ctx, pos) ==
  LET r == Optionaljclcod4f_24(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units182), pos)
Units2150 == <<4588, 55407, 15, 51>>
Chainjclcod4f_26(s, ctx) ==
  LET r == MemberValuejclcod4f_25(s, ctx, Units2150) IN IF r.c.type = "nullish" THEN Ok(r.s, Undefined) ELSE r
Logicaljclcod4f_27(s, ctx) ==
  LET r == Chainjclcod4f_26(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~IsNullish(Val(r)) THEN r ELSE Ok(r.s, Null)
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == Logicaljclcod4f_27(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2151 == <<4588, 55407, 15, 12>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2146, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2151, Val(c), Undefined, Argumentsjclcod4f_28(c.s, ctx), Units2146)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2136, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_30(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 157, 273>>, naming |-> [naming |-> "static", sfi |-> Units2139, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2139, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units2139))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_35(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units2135, TRUE, <<>>))
Binaryjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2136, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units2137, TRUE, <<>>))
Logicaljclcod4f_37(s, ctx) ==
  LET r == Unaryjclcod4f_35(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_36(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 274, 309>>, naming |-> [naming |-> "static", sfi |-> Units2140, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2140, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units2140))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_19(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_32(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_37(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 97, 100, 83, 97, 118, 101, 100, 67, 104, 111, 114, 100>>, converted, {}, a, "readSavedChord throws: ", ", at model.ts:7")
readSavedChord == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 97, 100, 65, 108, 105, 97, 115>>, converted, {}, a, "readAlias throws: ", ", at model.ts:13")
readAlias == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 67, 104, 111, 114, 100, 83, 121, 109, 98, 111, 108>>, converted.args)
keepsChordSymbol == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ readSavedChord
        \/ readAlias
Spec == /\ Init
        /\ [][Next]_vars
====
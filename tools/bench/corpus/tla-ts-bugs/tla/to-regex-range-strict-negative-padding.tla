---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 20
Units155 == StringUnits("test")
Units167 == StringUnits("relaxZeros")
Units199 == StringUnits("toRegexRange")
Units244 == StringUnits("tested")
Units245 == StringUnits("source")
Units246 == StringUnits("expectedSource")
Units247 == StringUnits("matchesMin")
Units248 == StringUnits("matchesMax")
Units249 == StringUnits("matchesWider")
Units250 == StringUnits("checkPaddedNegatives")
Units251 == StringUnits("checkPaddedPositives")
Units252 == StringUnits("strictPatternMatchesBounds")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units244, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units245, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units246, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units247, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units248, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units249, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_8(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units244, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units253 == StringUnits("(?:-0[1-9]|-10)")
Assignjclcod4f_9(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units246, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units253)))
Objectjclcod4f_10(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units167), Ok(o.s, False)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Units254 == StringUnits("-10")
Units255 == StringUnits("-01")
Argumentsjclcod4f_11(s, ctx) ==
  LET a3 == Objectjclcod4f_10(s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Str(Units254), Str(Units255), Val(a3)>>)
Units256 == <<4588, 55407, 13, 12>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units199, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units256, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units199)
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units245, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_12(t.s, ctx)))
Binaryjclcod4f_14(s, ctx) ==
  LET r == Ok(s, Str(<<94>>)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", IdentifierValue(r.s, ctx.lex, Units245, TRUE, <<>>))
Binaryjclcod4f_15(s, ctx) ==
  LET r == Binaryjclcod4f_14(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(<<36>>)))
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == Binaryjclcod4f_15(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units257 == StringUnits("RegExp")
Units258 == <<4588, 55407, 14, 17>>
Newjclcod4f_17(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units257, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units258, Val(r), Argumentsjclcod4f_16(r.s, ctx), Units257)
Units259 == StringUnits("regex")
Declarejclcod4f_18(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units259, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_17(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_19(s, ctx) ==
  LET r == LocalValue(s, 1, Units259) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units155), TRUE, Empty))
Units260 == <<4588, 55407, 15, 22>>
Units261 == StringUnits("regex.test")
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units260, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units254)>>), Units261)
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units247, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_20(t.s, ctx)))
Units262 == <<4588, 55407, 16, 22>>
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units262, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units255)>>), Units261)
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units248, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_23(t.s, ctx)))
Units263 == <<4588, 55407, 17, 24>>
Units264 == StringUnits("-010")
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units263, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units264)>>), Units261)
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units249, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_26(t.s, ctx)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_8(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_13(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_18(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_21(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_24(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_27(q6.s, ctx), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_28(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 279>>, naming |-> [naming |-> "static", sfi |-> Units250, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units250, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units250))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units265 == StringUnits("(?:0[1-9]|10)")
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units246, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units265)))
Units266 == StringUnits("01")
Units267 == StringUnits("10")
Argumentsjclcod4f_34(s, ctx) ==
  LET a3 == Objectjclcod4f_10(s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Str(Units266), Str(Units267), Val(a3)>>)
Units268 == <<4588, 55407, 23, 12>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units199, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units268, Val(c), Undefined, Argumentsjclcod4f_34(c.s, ctx), Units199)
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units245, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Units269 == <<4588, 55407, 24, 17>>
Newjclcod4f_40(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units257, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units269, Val(r), Argumentsjclcod4f_16(r.s, ctx), Units257)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units259, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_40(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units270 == <<4588, 55407, 25, 22>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units270, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units266)>>), Units261)
Assignjclcod4f_44(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units247, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_43(t.s, ctx)))
Units271 == <<4588, 55407, 26, 22>>
Calljclcod4f_46(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units271, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units267)>>), Units261)
Assignjclcod4f_47(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units248, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_46(t.s, ctx)))
Units272 == <<4588, 55407, 27, 24>>
Calljclcod4f_49(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units272, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<48, 49, 48>>)>>), Units261)
Assignjclcod4f_50(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units249, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_49(t.s, ctx)))
Statementsjclcod4f_51(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_8(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_32(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_36(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_41(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_44(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_47(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_50(q6.s, ctx), Val(q6))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_51(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 280, 551>>, naming |-> [naming |-> "static", sfi |-> Units251, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units251, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_52(l1.s, ctx, Str(Units251))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_54(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>))
Binaryjclcod4f_55(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units245, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units246, TRUE, <<>>))
Logicaljclcod4f_56(s, ctx) ==
  LET r == Binaryjclcod4f_55(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE IdentifierValue(r.s, ctx.lex, Units247, TRUE, <<>>)
Logicaljclcod4f_57(s, ctx) ==
  LET r == Logicaljclcod4f_56(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE IdentifierValue(r.s, ctx.lex, Units248, TRUE, <<>>)
Unaryjclcod4f_58(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units249, TRUE, <<>>))
Logicaljclcod4f_59(s, ctx) ==
  LET r == Logicaljclcod4f_57(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Unaryjclcod4f_58(r.s, ctx)
Logicaljclcod4f_60(s, ctx) ==
  LET r == Unaryjclcod4f_54(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_59(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 552, 644>>, naming |-> [naming |-> "static", sfi |-> Units252, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_61(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_62(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units252, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_61(l1.s, ctx, Str(Units252))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_60(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 80, 97, 100, 100, 101, 100, 78, 101, 103, 97, 116, 105, 118, 101, 115>>, converted, {}, a, "checkPaddedNegatives throws: ", ", at model.ts:10")
checkPaddedNegatives == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 80, 97, 100, 100, 101, 100, 80, 111, 115, 105, 116, 105, 118, 101, 115>>, converted, {}, a, "checkPaddedPositives throws: ", ", at model.ts:20")
checkPaddedPositives == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 116, 114, 105, 99, 116, 80, 97, 116, 116, 101, 114, 110, 77, 97, 116, 99, 104, 101, 115, 66, 111, 117, 110, 100, 115>>, converted.args)
strictPatternMatchesBounds == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkPaddedNegatives
        \/ checkPaddedPositives
Spec == /\ Init
        /\ [][Next]_vars
====
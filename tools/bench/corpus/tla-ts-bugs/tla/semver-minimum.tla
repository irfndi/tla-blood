---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 116
Units2 == StringUnits("2.0.0")
Units616 == StringUnits("range")
Units334 == StringUnits("version")
Units1262 == StringUnits("minVersion")
Units1267 == StringUnits("minimum")
Units1268 == StringUnits("expected")
Units1269 == StringUnits("choose")
Units1270 == StringUnits("includeEndpoint")
Units1271 == StringUnits("findsRelease")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1267, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1268, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1272 == StringUnits("newer")
Units1273 == StringUnits("3.0.0")
Conditionaljclcod4f_4(s, ctx) ==
  LET r == LocalValue(s, 2, Units1272) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units1273)) ELSE Ok(r.s, Str(Units2))
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1268, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_4(t.s, ctx))
Units1274 == StringUnits("empty")
Units1275 == StringUnits(">1.0.0 <1.0.1")
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units1274, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(Units1275))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1276 == StringUnits(" || ")
Binaryjclcod4f_7(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1268, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units1276)))
Binaryjclcod4f_8(s, ctx) ==
  LET r == Binaryjclcod4f_7(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 3, Units1274))
Binaryjclcod4f_9(s, ctx) ==
  LET r == LocalValue(s, 3, Units1274) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units1276)))
Binaryjclcod4f_10(s, ctx) ==
  LET r == Binaryjclcod4f_9(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", IdentifierValue(r.s, ctx.lex, Units1268, TRUE, <<>>))
Units1277 == StringUnits("reverse")
Conditionaljclcod4f_11(s, ctx) ==
  LET r == LocalValue(s, 1, Units1277) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Binaryjclcod4f_8(r.s, ctx) ELSE Binaryjclcod4f_10(r.s, ctx)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units616, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_11(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == LocalValue(s, 4, Units616) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1278 == <<4588, 55407, 10, 13>>
Calljclcod4f_14(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1262, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1278, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units1262)
Optionaljclcod4f_15(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_14(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF IsNullish(Val(r)) THEN Abrupt(r.s, Completion("nullish", Undefined, Empty)) ELSE r
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == Optionaljclcod4f_15(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units334), pos)
Units1279 == <<4588, 55407, 10, 32>>
Chainjclcod4f_17(s, ctx) ==
  LET r == MemberValuejclcod4f_16(s, ctx, Units1279) IN IF r.c.type = "nullish" THEN Ok(r.s, Undefined) ELSE r
Units1280 == StringUnits("none")
Logicaljclcod4f_18(s, ctx) ==
  LET r == Chainjclcod4f_17(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~IsNullish(Val(r)) THEN r ELSE Ok(r.s, Str(Units1280))
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1267, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Logicaljclcod4f_18(t.s, ctx))
Statementsjclcod4f_20(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_6(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_12(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_19(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_20(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 245>>, naming |-> [naming |-> "static", sfi |-> Units1269, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1269, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_21(l1.s, ctx, Str(Units1269))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1281 == StringUnits("1.0.1")
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1268, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1281)))
Units1282 == <<4588, 55407, 15, 13>>
Units1283 == StringUnits("2.0.0 || >1.0.0 <=1.0.1")
Calljclcod4f_24(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1262, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1282, Val(c), Undefined, Ok(c.s, <<Str(Units1283)>>), Units1262)
Optionaljclcod4f_25(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF IsNullish(Val(r)) THEN Abrupt(r.s, Completion("nullish", Undefined, Empty)) ELSE r
MemberValuejclcod4f_26(s, ctx, pos) ==
  LET r == Optionaljclcod4f_25(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units334), pos)
Units1284 == <<4588, 55407, 15, 52>>
Chainjclcod4f_27(s, ctx) ==
  LET r == MemberValuejclcod4f_26(s, ctx, Units1284) IN IF r.c.type = "nullish" THEN Ok(r.s, Undefined) ELSE r
Logicaljclcod4f_28(s, ctx) ==
  LET r == Chainjclcod4f_27(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~IsNullish(Val(r)) THEN r ELSE Ok(r.s, Str(Units1280))
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1267, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Logicaljclcod4f_28(t.s, ctx))
Statementsjclcod4f_30(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_23(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_29(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 246, 346>>, naming |-> [naming |-> "static", sfi |-> Units1270, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1270, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_31(l1.s, ctx, Str(Units1270))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_33(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1267, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1268, TRUE, <<>>))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 347, 372>>, naming |-> [naming |-> "static", sfi |-> Units1271, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1271, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units1271))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_30(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_33(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
            e2 == Convert1(e1.s, a[3])
        IN [s |-> e2.s, args |-> <<e1.v, e2.v>>]
  IN FaultActionOf(s, <<99, 104, 111, 111, 115, 101>>, converted, {}, a, "choose throws: ", ", at model.ts:6")
choose(reverse, newer) == heap' \in ApplyTo(Step2, <<heap, reverse, newer>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<105, 110, 99, 108, 117, 100, 101, 69, 110, 100, 112, 111, 105, 110, 116>>, converted, {}, a, "includeEndpoint throws: ", ", at model.ts:13")
includeEndpoint == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<102, 105, 110, 100, 115, 82, 101, 108, 101, 97, 115, 101>>, converted.args)
findsRelease == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ \E reverse \in BOOLEAN, newer \in BOOLEAN : choose(reverse, newer)
        \/ includeEndpoint
Spec == /\ Init
        /\ [][Next]_vars
====
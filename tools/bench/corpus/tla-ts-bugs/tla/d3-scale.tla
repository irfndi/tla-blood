---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 360
Units86 == StringUnits("value")
Units192 == StringUnits("color")
Units506 == StringUnits("string")
Units854 == StringUnits("scale")
Units879 == StringUnits("unknown")
Units901 == StringUnits("scale.unknown")
Units906 == StringUnits("copy")
Units912 == StringUnits("scale.copy")
Units1769 == StringUnits("black")
Units1815 == StringUnits("gray")
Units2392 == StringUnits("scaleQuantize")
Units2393 == StringUnits("expected")
Units2394 == StringUnits("read")
Units2395 == StringUnits("mapMissingOnCopy")
Units2396 == StringUnits("matchesMap")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units192, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2393, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2397 == StringUnits("dark")
Conditionaljclcod4f_4(s, ctx) ==
  LET r == LocalValue(s, 2, Units2397) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units1769)) ELSE Ok(r.s, Str(Units1815))
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == Conditionaljclcod4f_4(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units2398 == <<4588, 55407, 7, 17>>
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2392, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2398, Val(c), Undefined, Ok(c.s, <<>>), Units2392)
Memberjclcod4f_7(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units879), TRUE, Empty))
Units2399 == <<4588, 55407, 7, 33>>
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units2399, Val(c).f, Val(c).this, Argumentsjclcod4f_5(c.s, ctx))
Declarejclcod4f_9(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units854, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_8(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_10(s, ctx) ==
  LET r == LocalValue(s, 3, Units854) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units906), TRUE, Empty))
Units2400 == <<4588, 55407, 8, 31>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2400, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units912)
Conditionaljclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 1, Units906) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_11(r.s, ctx)) ELSE LocalValue(r.s, 3, Units854)
Units2401 == StringUnits("legend")
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units2401, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_12(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_14(s, ctx) ==
  LET r == LocalValue(s, 4, Units2401) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units879), TRUE, Empty))
Units2402 == <<4588, 55407, 9, 24>>
Units2403 == StringUnits("legend.unknown")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2402, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2403)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units86, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_15(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Typeofjclcod4f_17(s, ctx) ==
  TypeofThen(Ok(s, LocalReference(5, TRUE, Units86, TRUE)))
Binaryjclcod4f_18(s, ctx) ==
  LET r == Typeofjclcod4f_17(s, ctx) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units506)))
Conditionaljclcod4f_20(s, ctx) ==
  LET r == Binaryjclcod4f_18(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN LocalValue(r.s, 5, Units86) ELSE Typeofjclcod4f_17(r.s, ctx)
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units192, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_20(t.s, ctx))
Units2404 == <<4588, 55407, 11, 14>>
Calljclcod4f_22(s, ctx) ==
  LET c == LocalValue(s, 3, Units854) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2404, Val(c), Undefined, Ok(c.s, <<Null>>), Units854)
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2393, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_22(t.s, ctx)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_9(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_13(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_16(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_21(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_23(q4.s, ctx), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_24(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 269>>, naming |-> [naming |-> "static", sfi |-> Units2394, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2394, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units2394))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units2405 == <<4588, 55407, 15, 17>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2392, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2405, Val(c), Undefined, Ok(c.s, <<>>), Units2392)
Memberjclcod4f_28(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units879), TRUE, Empty))
Units2406 == <<4588, 55407, 15, 33>>
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units2406, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1815)>>))
Declarejclcod4f_30(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units854, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_29(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_31(s, ctx) ==
  LET r == LocalValue(s, 1, Units854) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units906), TRUE, Empty))
Units2407 == <<4588, 55407, 16, 24>>
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2407, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units912)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units2401, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_32(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_34(s, ctx) ==
  LET r == LocalValue(s, 1, Units854) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units879), TRUE, Empty))
Units2408 == <<4588, 55407, 17, 9>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2408, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1769)>>), Units901)
Units2409 == <<4588, 55407, 18, 11>>
Calljclcod4f_36(s, ctx) ==
  LET c == LocalValue(s, 2, Units2401) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units2409, Val(c), Undefined, Ok(c.s, <<Null>>), Units2401)
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units192, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_36(t.s, ctx)))
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2393, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1815)))
Statementsjclcod4f_39(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_30(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_33(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_35(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_37(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_38(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_39(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 270, 429>>, naming |-> [naming |-> "static", sfi |-> Units2395, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2395, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_40(l1.s, ctx, Str(Units2395))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units192, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units2393, TRUE, <<>>))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 430, 453>>, naming |-> [naming |-> "static", sfi |-> Units2396, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_43(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2396, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_43(l1.s, ctx, Str(Units2396))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_42(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
            e2 == Convert1(e1.s, a[3])
        IN [s |-> e2.s, args |-> <<e1.v, e2.v>>]
  IN FaultActionOf(s, <<114, 101, 97, 100>>, converted, {}, a, "read throws: ", ", at model.ts:6")
read(copy, dark) == heap' \in ApplyTo(Step2, <<heap, copy, dark>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 97, 112, 77, 105, 115, 115, 105, 110, 103, 79, 110, 67, 111, 112, 121>>, converted, {}, a, "mapMissingOnCopy throws: ", ", at model.ts:14")
mapMissingOnCopy == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 97, 116, 99, 104, 101, 115, 77, 97, 112>>, converted.args)
matchesMap == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ \E copy \in BOOLEAN, dark \in BOOLEAN : read(copy, dark)
        \/ mapMissingOnCopy
Spec == /\ Init
        /\ [][Next]_vars
====
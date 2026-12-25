---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 12
Units189 == StringUnits("to")
Units190 == StringUnits("get")
Units201 == StringUnits("rgb")
Units341 == StringUnits("tested")
Units342 == StringUnits("generated")
Units343 == StringUnits("parsed")
Units344 == StringUnits("expectedGenerated")
Units345 == StringUnits("expectedParsed")
Units346 == StringUnits("checkExponentAlpha")
Units347 == StringUnits("checkDecimalAlpha")
Units348 == StringUnits("readsGeneratedRgb")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units341, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units342, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units343, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units344, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units345, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_7(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units341, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units349 == StringUnits("colorString")
MemberValuejclcod4f_8(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units349, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units189), pos)
Units350 == <<4588, 55407, 11, 27>>
Memberjclcod4f_9(s, ctx) ==
  LET r == MemberValuejclcod4f_8(s, ctx, Units350) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units201), TRUE, Empty))
Units351 == <<4588, 55407, 11, 30>>
Units352 == <<14613, 14472, 10867, 50>>
Units353 == StringUnits("colorString.to.rgb")
Calljclcod4f_10(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units351, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 136, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 191, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 77, m |-> <<>>, e |-> 0]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units352, e |-> -71])>>), Units353)
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units342, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_10(t.s, ctx)))
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units342, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units349, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units190), pos)
Units354 == <<4588, 55407, 12, 39>>
Memberjclcod4f_14(s, ctx) ==
  LET r == MemberValuejclcod4f_13(s, ctx, Units354) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units201), TRUE, Empty))
Units355 == <<4588, 55407, 12, 43>>
Units356 == StringUnits("colorString.get.rgb")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units355, Val(c).f, Val(c).this, Argumentsjclcod4f_12(c.s, ctx), Units356)
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units357 == StringUnits("JSON")
Units358 == StringUnits("stringify")
Memberjclcod4f_17(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units357, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units358), TRUE, Empty))
Units359 == <<4588, 55407, 12, 17>>
Units360 == StringUnits("JSON.stringify")
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units359, Val(c).f, Val(c).this, Argumentsjclcod4f_16(c.s, ctx), Units360)
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units343, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_18(t.s, ctx)))
Units361 == StringUnits("rgba(136, 191, 77, 7.5e-7)")
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units344, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units361)))
Units362 == StringUnits("[136,191,77,7.5e-7]")
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units345, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units362)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_7(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_19(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_20(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_21(q4.s, ctx), Val(q4))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 235>>, naming |-> [naming |-> "static", sfi |-> Units346, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units346, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_23(l1.s, ctx, Str(Units346))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units363 == <<4588, 55407, 19, 27>>
Memberjclcod4f_27(s, ctx) ==
  LET r == MemberValuejclcod4f_8(s, ctx, Units363) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units201), TRUE, Empty))
Units364 == <<4588, 55407, 19, 30>>
Units365 == <<28045, 16747, 7134, 134>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units364, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 136, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 191, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 77, m |-> <<>>, e |-> 0]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units365, e |-> -72])>>), Units353)
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units342, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_28(t.s, ctx)))
Units366 == <<4588, 55407, 20, 39>>
Memberjclcod4f_32(s, ctx) ==
  LET r == MemberValuejclcod4f_13(s, ctx, Units366) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units201), TRUE, Empty))
Units367 == <<4588, 55407, 20, 43>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units367, Val(c).f, Val(c).this, Argumentsjclcod4f_12(c.s, ctx), Units356)
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_33(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units368 == <<4588, 55407, 20, 17>>
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units368, Val(c).f, Val(c).this, Argumentsjclcod4f_34(c.s, ctx), Units360)
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units343, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_36(t.s, ctx)))
Units369 == StringUnits("rgba(136, 191, 77, 0.000001)")
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units344, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units369)))
Units370 == StringUnits("[136,191,77,0.000001]")
Assignjclcod4f_39(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units345, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units370)))
Statementsjclcod4f_40(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_7(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_29(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_37(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_38(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_39(q4.s, ctx), Val(q4))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 236, 476>>, naming |-> [naming |-> "static", sfi |-> Units347, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units347, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units347))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_43(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units341, TRUE, <<>>))
Binaryjclcod4f_44(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units342, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units344, TRUE, <<>>))
Binaryjclcod4f_45(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units343, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units345, TRUE, <<>>))
Logicaljclcod4f_46(s, ctx) ==
  LET r == Binaryjclcod4f_44(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_45(r.s, ctx)
Logicaljclcod4f_47(s, ctx) ==
  LET r == Unaryjclcod4f_43(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_46(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 477, 555>>, naming |-> [naming |-> "static", sfi |-> Units348, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units348, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units348))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_22(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_40(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_47(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 69, 120, 112, 111, 110, 101, 110, 116, 65, 108, 112, 104, 97>>, converted, {}, a, "checkExponentAlpha throws: ", ", at model.ts:9")
checkExponentAlpha == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 68, 101, 99, 105, 109, 97, 108, 65, 108, 112, 104, 97>>, converted, {}, a, "checkDecimalAlpha throws: ", ", at model.ts:17")
checkDecimalAlpha == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 97, 100, 115, 71, 101, 110, 101, 114, 97, 116, 101, 100, 82, 103, 98>>, converted.args)
readsGeneratedRgb == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkExponentAlpha
        \/ checkDecimalAlpha
Spec == /\ Init
        /\ [][Next]_vars
====
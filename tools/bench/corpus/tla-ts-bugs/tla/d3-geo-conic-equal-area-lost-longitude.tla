---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units14 == StringUnits("Math")
Units1 == StringUnits("0")
Units2 == StringUnits("1")
Units20 == StringUnits("result")
Units7 == StringUnits("p")
Units9 == StringUnits("longitude")
Units11 == StringUnits("invert")
Units15 == StringUnits("round")
Memberjclcod4f_16(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units14, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units15), TRUE, Empty))
Units17 == StringUnits("Math.round")
Units5 == StringUnits("parallels")
Arrayjclcod4f_1(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units2), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 90, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_2(s, ctx) ==
  LET a1 == Arrayjclcod4f_1(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3 == StringUnits("geoConicEqualArea")
Units4 == <<4588, 55407, 8, 13>>
Calljclcod4f_3(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4, Val(c), Undefined, Ok(c.s, <<>>), Units3)
Memberjclcod4f_4(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_3(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units5), TRUE, Empty))
Units6 == <<4588, 55407, 8, 33>>
Calljclcod4f_5(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_4(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units6, Val(c).f, Val(c).this, Argumentsjclcod4f_2(c.s, ctx))
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units7, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_5(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units8 == StringUnits("tested")
Assignjclcod4f_7(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units1), LocalValue(a.s, 1, Units9)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units2), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 45, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units10 == <<4588, 55407, 10, 39>>
Calljclcod4f_10(s, ctx) ==
  LET c == LocalValue(s, 2, Units7) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units10, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units7)
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 2, Units7) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units11), TRUE, Empty))
Units12 == <<4588, 55407, 10, 32>>
Units13 == StringUnits("p.invert")
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx), Units13)
Memberjclcod4f_14(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units16 == <<4588, 55407, 10, 24>>
Calljclcod4f_17(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_16(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units16, Val(c).f, Val(c).this, Argumentsjclcod4f_15(c.s, ctx), Units17)
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_17(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units18 == StringUnits("String")
Units19 == <<4588, 55407, 10, 12>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units18, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units19, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units18)
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units20, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_19(t.s, ctx)))
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units9) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units21 == <<4588, 55407, 11, 14>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units18, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units21, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units18)
Units22 == StringUnits("expected")
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units22, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_22(t.s, ctx)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_20(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_23(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_24(s, bodyCtx)
Units23 == StringUnits("readLongitude")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 203>>, naming |-> [naming |-> "static", sfi |-> Units23, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_25(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units23), <<>>), "FunctionDeclaration", f.v), f.v)
Units24 == StringUnits("horizontalRadius")
Units25 == StringUnits("slopingRadius")
Units26 == StringUnits("longitudeMatches")
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units20, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units22, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units27 == <<4588, 55407, 14, 41>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units23, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 120, m |-> <<>>, e |-> 0])>>), Units23)
Statementsjclcod4f_31(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_30(s, ctx)), Empty)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 204, 232>>, naming |-> [naming |-> "static", sfi |-> Units24, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units24, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_32(l1.s, ctx, Str(Units24))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units28 == <<4588, 55407, 15, 38>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units23, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 110, m |-> <<>>, e |-> 0])>>), Units23)
Statementsjclcod4f_35(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_34(s, ctx)), Empty)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 233, 261>>, naming |-> [naming |-> "static", sfi |-> Units25, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units25, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units25))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_38(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units8, TRUE, <<>>))
Binaryjclcod4f_39(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units20, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units22, TRUE, <<>>))
Logicaljclcod4f_40(s, ctx) ==
  LET r == Unaryjclcod4f_38(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_39(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 262, 297>>, naming |-> [naming |-> "static", sfi |-> Units26, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units26, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units26))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_31(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_35(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_40(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<104, 111, 114, 105, 122, 111, 110, 116, 97, 108, 82, 97, 100, 105, 117, 115>>, converted, {})
horizontalRadius == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 108, 111, 112, 105, 110, 103, 82, 97, 100, 105, 117, 115>>, converted, {})
slopingRadius == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 111, 110, 103, 105, 116, 117, 100, 101, 77, 97, 116, 99, 104, 101, 115>>, converted.args)
longitudeMatches == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ horizontalRadius
        \/ slopingRadius
Spec == /\ Init
        /\ [][Next]_vars
====
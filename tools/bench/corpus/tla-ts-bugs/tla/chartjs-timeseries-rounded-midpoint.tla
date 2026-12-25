---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units3 == StringUnits("type")
Units11 == StringUnits("reverse")
Units21 == StringUnits("0")
Units22 == StringUnits("1")
Units23 == StringUnits("2")
Units8 == StringUnits("options")
Units36 == StringUnits("result")
Units14 == StringUnits("max")
Units13 == StringUnits("min")
Units16 == StringUnits("left")
Units17 == StringUnits("right")
Units10 == StringUnits("bottom")
Units2 == StringUnits("x")
Units15 == StringUnits("last")
Units12 == StringUnits("offset")
Units9 == StringUnits("position")
Units31 == StringUnits("getPixelForValue")
Units5 == StringUnits("TimeSeriesScale")
Units1 == StringUnits("id")
Units34 == StringUnits("String")
Units7 == StringUnits("axis")
Units18 == StringUnits("_cache")
Units24 == StringUnits("configure")
Units20 == StringUnits("all")
Units27 == StringUnits("initOffsets")
Units4 == StringUnits("timeseries")
Objectjclcod4f_1(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1), Ok(o.s, Str(Units2))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units3), Ok(p1.s, Str(Units4))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_2(s, ctx) ==
  LET a1 == Objectjclcod4f_1(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units6 == <<4588, 55407, 8, 16>>
Newjclcod4f_3(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units6, Val(r), Argumentsjclcod4f_2(r.s, ctx), Units5)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units7, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_3(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_5(s, ctx) ==
  LET r == LocalValue(s, 2, Units7) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units8), TRUE, Empty))
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units7), Ok(o.s, Str(Units2))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units9), Ok(p1.s, Str(Units10))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units11), Ok(p2.s, False)) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units12), Ok(p3.s, False)) IN IF IsAbrupt(p4) THEN p4 ELSE
  Ok(p4.s, Val(o))
Assignjclcod4f_7(s, ctx) ==
  LET t == Memberjclcod4f_5(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Objectjclcod4f_6(t.s, ctx))
Memberjclcod4f_8(s, ctx) ==
  LET r == LocalValue(s, 2, Units7) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units13), TRUE, Empty))
Assignjclcod4f_9(s, ctx) ==
  LET t == Memberjclcod4f_8(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Memberjclcod4f_10(s, ctx) ==
  LET r == LocalValue(s, 2, Units7) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units14), TRUE, Empty))
Assignjclcod4f_11(s, ctx) ==
  LET t == Memberjclcod4f_10(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units15))
Memberjclcod4f_12(s, ctx) ==
  LET r == LocalValue(s, 2, Units7) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units16), TRUE, Empty))
Assignjclcod4f_13(s, ctx) ==
  LET t == Memberjclcod4f_12(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Memberjclcod4f_14(s, ctx) ==
  LET r == LocalValue(s, 2, Units7) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units17), TRUE, Empty))
Assignjclcod4f_15(s, ctx) ==
  LET t == Memberjclcod4f_14(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 300, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units7) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units18), pos)
Units19 == <<4588, 55407, 14, 8>>
Memberjclcod4f_17(s, ctx) ==
  LET r == MemberValuejclcod4f_16(s, ctx, Units19) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units20), TRUE, Empty))
Arrayjclcod4f_18(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units21), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units22), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units23), LocalValue(e2.s, 1, Units15)) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Assignjclcod4f_19(s, ctx) ==
  LET t == Memberjclcod4f_17(s, ctx) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Arrayjclcod4f_18(t.s, ctx))
Memberjclcod4f_20(s, ctx) ==
  LET r == LocalValue(s, 2, Units7) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units24), TRUE, Empty))
Units25 == <<4588, 55407, 15, 8>>
Units26 == StringUnits("axis.configure")
Calljclcod4f_21(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_20(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units25, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units26)
Memberjclcod4f_22(s, ctx) ==
  LET r == LocalValue(s, 2, Units7) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units27), TRUE, Empty))
Units28 == <<4588, 55407, 16, 8>>
Units29 == StringUnits("axis.initOffsets")
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units29)
Units30 == StringUnits("tested")
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units30, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Memberjclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 2, Units7) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units31), TRUE, Empty))
Units32 == <<4588, 55407, 18, 24>>
Units33 == StringUnits("axis.getPixelForValue")
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units32, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>), Units33)
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units35 == <<4588, 55407, 18, 12>>
Calljclcod4f_28(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units34, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units35, Val(c), Undefined, Argumentsjclcod4f_27(c.s, ctx), Units34)
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units36, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_28(t.s, ctx)))
Units37 == StringUnits("expected")
Units38 == StringUnits("150")
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units37, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units38)))
Statementsjclcod4f_31(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_9(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_11(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_13(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_15(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_19(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  LET q8 == StatementResult(GetValueThen(Calljclcod4f_21(q7.s, ctx)), Val(q7)) IN IF IsAbrupt(q8) THEN q8 ELSE
  LET q9 == StatementResult(GetValueThen(Calljclcod4f_23(q8.s, ctx)), Val(q8)) IN IF IsAbrupt(q9) THEN q9 ELSE
  LET q10 == StatementResult(Assignjclcod4f_24(q9.s, ctx), Val(q9)) IN IF IsAbrupt(q10) THEN q10 ELSE
  LET q11 == StatementResult(Assignjclcod4f_29(q10.s, ctx), Val(q10)) IN IF IsAbrupt(q11) THEN q11 ELSE
  StatementResult(Assignjclcod4f_30(q11.s, ctx), Val(q11))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_31(s, bodyCtx)
Units39 == StringUnits("measure")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 412>>, naming |-> [naming |-> "static", sfi |-> Units39, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_32(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units39), <<>>), "FunctionDeclaration", f.v), f.v)
Units40 == StringUnits("shorterSecondGap")
Units41 == StringUnits("equalGaps")
Units42 == StringUnits("middleIsCentered")
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units30, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units36, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units37, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units43 == <<4588, 55407, 22, 41>>
Calljclcod4f_37(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units39, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units43, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>), Units39)
Statementsjclcod4f_38(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_37(s, ctx)), Empty)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 413, 433>>, naming |-> [naming |-> "static", sfi |-> Units40, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units40, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units40))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units44 == <<4588, 55407, 23, 34>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units39, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units44, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0])>>), Units39)
Statementsjclcod4f_42(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_41(s, ctx)), Empty)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 434, 454>>, naming |-> [naming |-> "static", sfi |-> Units41, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_43(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units41, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_43(l1.s, ctx, Str(Units41))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_45(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units30, TRUE, <<>>))
Binaryjclcod4f_46(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units36, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units37, TRUE, <<>>))
Logicaljclcod4f_47(s, ctx) ==
  LET r == Unaryjclcod4f_45(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_46(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 455, 490>>, naming |-> [naming |-> "static", sfi |-> Units42, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units42, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units42))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_38(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_42(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_47(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 104, 111, 114, 116, 101, 114, 83, 101, 99, 111, 110, 100, 71, 97, 112>>, converted, {})
shorterSecondGap == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 113, 117, 97, 108, 71, 97, 112, 115>>, converted, {})
equalGaps == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 105, 100, 100, 108, 101, 73, 115, 67, 101, 110, 116, 101, 114, 101, 100>>, converted.args)
middleIsCentered == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ shorterSecondGap
        \/ equalGaps
Spec == /\ Init
        /\ [][Next]_vars
====
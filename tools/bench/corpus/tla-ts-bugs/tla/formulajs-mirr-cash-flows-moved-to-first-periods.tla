---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 19
Units60 == StringUnits("0")
Units87 == StringUnits("1")
Units161 == StringUnits("MIRR")
Units165 == StringUnits("rate")
Units198 == StringUnits("2")
Units199 == StringUnits("3")
Units200 == StringUnits("4")
Units201 == StringUnits("5")
Units286 == StringUnits("tested")
Units287 == StringUnits("expected")
Units288 == StringUnits("rateWithLaterPayment")
Units289 == StringUnits("rateWithOneOutlay")
Units290 == StringUnits("ignoredCells")
Units291 == StringUnits("leadingZero")
Units292 == StringUnits("rateUsesEachPeriod")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units286, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units165, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units287, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units286, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Unaryjclcod4f_6(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1000, m |-> <<>>, e |-> 0])))
Unaryjclcod4f_7(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 500, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units60), Unaryjclcod4f_6(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units87), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 800, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units198), Unaryjclcod4f_7(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units199), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 900, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Units293 == <<19661, 6553, 13107, 102>>
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units293, e |-> -55]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units293, e |-> -55])>>)
Units294 == <<4588, 55407, 9, 10>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units161, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units294, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units161)
Units295 == StringUnits("toFixed")
Memberjclcod4f_11(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units295), TRUE, Empty))
Units296 == <<4588, 55407, 9, 50>>
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units296, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0])>>))
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units165, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_12(t.s, ctx)))
Units297 == StringUnits("0.097460")
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units287, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units297)))
Statementsjclcod4f_15(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_13(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_14(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 112>>, naming |-> [naming |-> "static", sfi |-> Units288, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_16(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units288, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_16(l1.s, ctx, Str(Units288))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_19(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 75000, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_20(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units60), Unaryjclcod4f_19(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units87), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 12000, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units198), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 15000, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units199), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 18000, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units200), Ok(e4.s, Num([k |-> "int", neg |-> FALSE, i |-> 21000, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(Units201), Ok(e5.s, Num([k |-> "int", neg |-> FALSE, i |-> 24000, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e6) THEN e6 ELSE
  Ok(e6.s, 6))
Units298 == <<9175, 31457, 23592, 30>>
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == Arrayjclcod4f_20(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units293, e |-> -55]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units298, e |-> -53])>>)
Units299 == <<4588, 55407, 15, 10>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units161, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units299, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units161)
Memberjclcod4f_23(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units295), TRUE, Empty))
Units300 == <<4588, 55407, 15, 71>>
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units300, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0])>>))
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units165, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_24(t.s, ctx)))
Units301 == StringUnits("0.079717")
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units287, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units301)))
Statementsjclcod4f_27(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_25(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_26(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 113, 245>>, naming |-> [naming |-> "static", sfi |-> Units289, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_28(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units289, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_28(l1.s, ctx, Str(Units289))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_31(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_32(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units60), Ok(a.s, False)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units87), Ok(e1.s, Null)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units198), Unaryjclcod4f_31(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units199), Ok(e3.s, Str(<<53, 48>>))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units200), Ok(e4.s, True)) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(Units201), Ok(e5.s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e6) THEN e6 ELSE
  Ok(e6.s, 6))
Units302 == <<1>>
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == Arrayjclcod4f_32(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units302, e |-> -2]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Units303 == <<4588, 55407, 21, 10>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units161, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units303, Val(c), Undefined, Argumentsjclcod4f_33(c.s, ctx), Units161)
Memberjclcod4f_35(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_34(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units295), TRUE, Empty))
Units304 == <<4588, 55407, 21, 62>>
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units304, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0])>>))
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units165, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_36(t.s, ctx)))
Units305 == StringUnits("0.000000")
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units287, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units305)))
Statementsjclcod4f_39(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_38(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 246, 369>>, naming |-> [naming |-> "static", sfi |-> Units290, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units290, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_40(l1.s, ctx, Str(Units290))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_44(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units60), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units87), Unaryjclcod4f_31(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units198), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_45(s, ctx) ==
  LET a1 == Arrayjclcod4f_44(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units302, e |-> -2]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Units306 == <<4588, 55407, 27, 10>>
Calljclcod4f_46(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units161, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units306, Val(c), Undefined, Argumentsjclcod4f_45(c.s, ctx), Units161)
Memberjclcod4f_47(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_46(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units295), TRUE, Empty))
Units307 == <<4588, 55407, 27, 40>>
Calljclcod4f_48(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_47(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units307, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0])>>))
Assignjclcod4f_49(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units165, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_48(t.s, ctx)))
Units308 == StringUnits("0.118034")
Assignjclcod4f_50(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units287, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units308)))
Statementsjclcod4f_51(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_49(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_50(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 370, 471>>, naming |-> [naming |-> "static", sfi |-> Units291, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_52(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_53(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units291, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_52(l1.s, ctx, Str(Units291))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_54(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units286, TRUE, <<>>))
Binaryjclcod4f_55(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units165, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units287, TRUE, <<>>))
Logicaljclcod4f_56(s, ctx) ==
  LET r == Unaryjclcod4f_54(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_55(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 472, 505>>, naming |-> [naming |-> "static", sfi |-> Units292, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_57(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_58(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units292, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_57(l1.s, ctx, Str(Units292))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_15(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_27(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_39(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_51(i.s, i.ctx)
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_56(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 97, 116, 101, 87, 105, 116, 104, 76, 97, 116, 101, 114, 80, 97, 121, 109, 101, 110, 116>>, converted, {}, a, "rateWithLaterPayment throws: ", ", at model.ts:7")
rateWithLaterPayment == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 97, 116, 101, 87, 105, 116, 104, 79, 110, 101, 79, 117, 116, 108, 97, 121>>, converted, {}, a, "rateWithOneOutlay throws: ", ", at model.ts:13")
rateWithOneOutlay == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<105, 103, 110, 111, 114, 101, 100, 67, 101, 108, 108, 115>>, converted, {}, a, "ignoredCells throws: ", ", at model.ts:19")
ignoredCells == heap' \in ApplyTo(Step3, <<heap>>)
Step4(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 101, 97, 100, 105, 110, 103, 90, 101, 114, 111>>, converted, {}, a, "leadingZero throws: ", ", at model.ts:25")
leadingZero == heap' \in ApplyTo(Step4, <<heap>>)
Check5(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 97, 116, 101, 85, 115, 101, 115, 69, 97, 99, 104, 80, 101, 114, 105, 111, 100>>, converted.args)
rateUsesEachPeriod == ApplyTo(Check5, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ rateWithLaterPayment
        \/ rateWithOneOutlay
        \/ ignoredCells
        \/ leadingZero
Spec == /\ Init
        /\ [][Next]_vars
====
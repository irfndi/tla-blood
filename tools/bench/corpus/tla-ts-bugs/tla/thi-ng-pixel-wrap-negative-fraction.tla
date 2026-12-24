---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 346
Units56 == StringUnits("1")
Units59 == StringUnits("wrap")
Units146 == StringUnits("defSampler")
Units147 == StringUnits("IntBuffer")
Units266 == StringUnits("GRAY8")
Units328 == StringUnits("0")
Units359 == StringUnits("String")
Units657 == <<1>>
Units713 == StringUnits("Uint8Array")
Units844 == StringUnits("result")
Unarynve86xys_1967(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units657, e |-> -1])))
Units871 == <<3>>
Units1730 == StringUnits("tested")
Units1731 == StringUnits("expected")
Units1732 == StringUnits("leftCopy")
Units1733 == StringUnits("originalTile")
Units1734 == StringUnits("tileRepeats")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1730, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units844, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1731, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1730, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units328), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units56), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 9, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1735 == <<4588, 55407, 9, 42>>
Newjclcod4f_8(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units713, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1735, Val(r), Argumentsjclcod4f_7(r.s, ctx), Units713)
Argumentsjclcod4f_9(s, ctx) ==
  LET a3 == IdentifierValue(s, ctx.lex, Units266, TRUE, <<>>) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Newjclcod4f_8(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a3), Val(a4)>>)
Units1736 == <<4588, 55407, 9, 15>>
Newjclcod4f_10(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units147, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1736, Val(r), Argumentsjclcod4f_9(r.s, ctx), Units147)
Units1737 == StringUnits("row")
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1737, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_10(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == Unarynve86xys_1967(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units657, e |-> -1])>>)
Units1738 == StringUnits("nearest")
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units1737) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Str(Units1738), Str(Units59)>>)
Units1739 == <<4588, 55407, 10, 19>>
Calljclcod4f_15(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units146, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1739, Val(c), Undefined, Argumentsjclcod4f_14(c.s, ctx), Units146)
Units1740 == <<4588, 55407, 10, 53>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1740, Val(c).f, Val(c).this, Argumentsjclcod4f_13(c.s, ctx))
Argumentsjclcod4f_17(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1741 == <<4588, 55407, 10, 12>>
Calljclcod4f_18(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units359, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1741, Val(c), Undefined, Argumentsjclcod4f_17(c.s, ctx), Units359)
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units844, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_18(t.s, ctx)))
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1731, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<57>>)))
Statementsjclcod4f_21(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_19(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_20(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_21(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 176>>, naming |-> [naming |-> "static", sfi |-> Units1732, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_22(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_23(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1732, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_22(l1.s, ctx, Str(Units1732))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1742 == <<4588, 55407, 16, 42>>
Newjclcod4f_27(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units713, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1742, Val(r), Argumentsjclcod4f_7(r.s, ctx), Units713)
Argumentsjclcod4f_28(s, ctx) ==
  LET a3 == IdentifierValue(s, ctx.lex, Units266, TRUE, <<>>) IN IF IsAbrupt(a3) THEN a3 ELSE
  LET a4 == Newjclcod4f_27(a3.s, ctx) IN IF IsAbrupt(a4) THEN a4 ELSE
  Ok(a4.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a3), Val(a4)>>)
Units1743 == <<4588, 55407, 16, 15>>
Newjclcod4f_29(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units147, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1743, Val(r), Argumentsjclcod4f_28(r.s, ctx), Units147)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1737, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_29(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1744 == <<4588, 55407, 17, 19>>
Calljclcod4f_32(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units146, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1744, Val(c), Undefined, Argumentsjclcod4f_14(c.s, ctx), Units146)
Units1745 == <<4588, 55407, 17, 53>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1745, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units871, e |-> -1]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units657, e |-> -1])>>))
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_33(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1746 == <<4588, 55407, 17, 12>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units359, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1746, Val(c), Undefined, Argumentsjclcod4f_34(c.s, ctx), Units359)
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units844, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_30(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_36(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_20(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_38(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 177, 351>>, naming |-> [naming |-> "static", sfi |-> Units1733, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1733, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units1733))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_41(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1730, TRUE, <<>>))
Binaryjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units844, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1731, TRUE, <<>>))
Logicaljclcod4f_43(s, ctx) ==
  LET r == Unaryjclcod4f_41(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_42(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 352, 387>>, naming |-> [naming |-> "static", sfi |-> Units1734, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1734, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units1734))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_43(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 101, 102, 116, 67, 111, 112, 121>>, converted, {})
leftCopy == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 114, 105, 103, 105, 110, 97, 108, 84, 105, 108, 101>>, converted, {})
originalTile == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<116, 105, 108, 101, 82, 101, 112, 101, 97, 116, 115>>, converted.args)
tileRepeats == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ leftCopy
        \/ originalTile
Spec == /\ Init
        /\ [][Next]_vars
====
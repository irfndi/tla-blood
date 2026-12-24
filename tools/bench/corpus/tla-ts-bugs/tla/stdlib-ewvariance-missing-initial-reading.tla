---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 82
Units152 == StringUnits("String")
Units639 == StringUnits("increwvariance")
Units648 == StringUnits("tested")
Units649 == StringUnits("result")
Units650 == StringUnits("expected")
Units651 == StringUnits("missingFirst")
Units652 == StringUnits("missingSecond")
Units653 == StringUnits("missingVariancePersists")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units648, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units649, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units650, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units654 == <<4588, 55407, 8, 13>>
Units655 == <<1>>
Calljclcod4f_5(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units639, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units654, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units655, e |-> -1])>>), Units639)
Units656 == StringUnits("a")
Declarejclcod4f_6(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units656, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_5(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, <<78, 97, 78>>, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units657 == <<4588, 55407, 9, 19>>
Calljclcod4f_8(s, ctx) ==
  LET c == LocalValue(s, 1, Units656) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units657, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units656)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units658 == <<4588, 55407, 9, 12>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units152, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units658, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units152)
Units659 == StringUnits(",")
Binaryjclcod4f_11(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units659)))
Units660 == <<4588, 55407, 9, 42>>
Calljclcod4f_12(s, ctx) ==
  LET c == LocalValue(s, 1, Units656) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units660, Val(c), Undefined, Ok(c.s, <<>>), Units656)
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units661 == <<4588, 55407, 9, 35>>
Calljclcod4f_14(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units152, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units661, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units152)
Binaryjclcod4f_15(s, ctx) ==
  LET r == Binaryjclcod4f_11(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_14(r.s, ctx)))
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units649, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_15(t.s, ctx))
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units648, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units662 == StringUnits("NaN,NaN")
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units650, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units662)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_16(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_17(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_18(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_19(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 130>>, naming |-> [naming |-> "static", sfi |-> Units651, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units651, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units651))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units663 == <<4588, 55407, 15, 13>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units639, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units663, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units655, e |-> -1])>>), Units639)
Declarejclcod4f_23(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units656, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_22(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units664 == <<4588, 55407, 16, 3>>
Calljclcod4f_24(s, ctx) ==
  LET c == LocalValue(s, 1, Units656) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units664, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 22, m |-> <<>>, e |-> 0])>>), Units656)
Units665 == <<4588, 55407, 17, 19>>
Calljclcod4f_26(s, ctx) ==
  LET c == LocalValue(s, 1, Units656) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units665, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units656)
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units666 == <<4588, 55407, 17, 12>>
Calljclcod4f_28(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units152, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units666, Val(c), Undefined, Argumentsjclcod4f_27(c.s, ctx), Units152)
Binaryjclcod4f_29(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units659)))
Units667 == <<4588, 55407, 17, 42>>
Calljclcod4f_30(s, ctx) ==
  LET c == LocalValue(s, 1, Units656) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units667, Val(c), Undefined, Ok(c.s, <<>>), Units656)
Argumentsjclcod4f_31(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_30(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units668 == <<4588, 55407, 17, 35>>
Calljclcod4f_32(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units152, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units668, Val(c), Undefined, Argumentsjclcod4f_31(c.s, ctx), Units152)
Binaryjclcod4f_33(s, ctx) ==
  LET r == Binaryjclcod4f_29(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_32(r.s, ctx)))
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units649, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_33(t.s, ctx))
Statementsjclcod4f_37(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_23(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_24(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_34(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_17(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_18(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_37(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 131, 269>>, naming |-> [naming |-> "static", sfi |-> Units652, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units652, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units652))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_40(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units648, TRUE, <<>>))
Binaryjclcod4f_41(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units649, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units650, TRUE, <<>>))
Logicaljclcod4f_42(s, ctx) ==
  LET r == Unaryjclcod4f_40(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_41(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 270, 305>>, naming |-> [naming |-> "static", sfi |-> Units653, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_43(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units653, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_43(l1.s, ctx, Str(Units653))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_42(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 105, 115, 115, 105, 110, 103, 70, 105, 114, 115, 116>>, converted, {})
missingFirst == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 105, 115, 115, 105, 110, 103, 83, 101, 99, 111, 110, 100>>, converted, {})
missingSecond == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 105, 115, 115, 105, 110, 103, 86, 97, 114, 105, 97, 110, 99, 101, 80, 101, 114, 115, 105, 115, 116, 115>>, converted.args)
missingVariancePersists == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ missingFirst
        \/ missingSecond
Spec == /\ Init
        /\ [][Next]_vars
====
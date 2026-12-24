---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 24
Units29 == StringUnits("length")
Units35 == StringUnits("0")
Units37 == StringUnits("1")
Units69 == StringUnits("wordWrap")
Units74 == StringUnits("always")
Units111 == StringUnits("tested")
Units112 == StringUnits("result")
Units113 == StringUnits("expected")
Units114 == StringUnits("defaultSpacing")
Units115 == StringUnits("explicitSpacing")
Units116 == StringUnits("fitsOneLine")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units111, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units112, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units113, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units111, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  Ok(o.s, Val(o))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units35), Ok(a.s, Str(<<114, 101, 100>>))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units37), Ok(e1.s, Str(<<102, 111, 120>>))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_8(s, ctx) ==
  LET a2 == Objectjclcod4f_6(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Arrayjclcod4f_7(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0]), Val(a2), Val(a3)>>)
Units117 == <<4588, 55407, 9, 23>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units69, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units117, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units69)
Arrayjclcod4f_10(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == GetValueThen(Calljclcod4f_9(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIterator(e1.s, Val(e1), "sync") IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  Ok(e1p.s, Val(e1p)))
MemberValuejclcod4f_11(s, ctx, pos) ==
  LET r == Arrayjclcod4f_10(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units29), pos)
Units118 == <<4588, 55407, 9, 56>>
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == MemberValuejclcod4f_11(s, ctx, Units118) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units119 == StringUnits("String")
Units120 == <<4588, 55407, 9, 12>>
Calljclcod4f_13(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units119, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units120, Val(c), Undefined, Argumentsjclcod4f_12(c.s, ctx), Units119)
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units112, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_13(t.s, ctx)))
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units113, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units37)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 108>>, naming |-> [naming |-> "static", sfi |-> Units114, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_17(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units114, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_17(l1.s, ctx, Str(Units114))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units74), Ok(o.s, False)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_22(s, ctx) ==
  LET a2 == Objectjclcod4f_20(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Arrayjclcod4f_7(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0]), Val(a2), Val(a3)>>)
Units121 == <<4588, 55407, 15, 23>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units69, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units121, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units69)
Arrayjclcod4f_24(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == GetValueThen(Calljclcod4f_23(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIterator(e1.s, Val(e1), "sync") IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  Ok(e1p.s, Val(e1p)))
MemberValuejclcod4f_25(s, ctx, pos) ==
  LET r == Arrayjclcod4f_24(s, ctx) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units29), pos)
Units122 == <<4588, 55407, 15, 71>>
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == MemberValuejclcod4f_25(s, ctx, Units122) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units123 == <<4588, 55407, 15, 12>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units119, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units123, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units119)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units112, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Statementsjclcod4f_30(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_28(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 109, 231>>, naming |-> [naming |-> "static", sfi |-> Units115, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units115, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_31(l1.s, ctx, Str(Units115))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_33(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units111, TRUE, <<>>))
Binaryjclcod4f_34(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units112, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units113, TRUE, <<>>))
Logicaljclcod4f_35(s, ctx) ==
  LET r == Unaryjclcod4f_33(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_34(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 232, 267>>, naming |-> [naming |-> "static", sfi |-> Units116, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units116, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units116))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_16(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_30(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_35(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 101, 102, 97, 117, 108, 116, 83, 112, 97, 99, 105, 110, 103>>, converted, {})
defaultSpacing == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 120, 112, 108, 105, 99, 105, 116, 83, 112, 97, 99, 105, 110, 103>>, converted, {})
explicitSpacing == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<102, 105, 116, 115, 79, 110, 101, 76, 105, 110, 101>>, converted.args)
fitsOneLine == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ defaultSpacing
        \/ explicitSpacing
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 32
Units46 == StringUnits("NaN")
Argumentsnve86xys_372(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units48) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units177 == StringUnits("nan")
Units215 == StringUnits("format")
Units360 == StringUnits("formatLocale")
Units361 == StringUnits("text")
Units362 == StringUnits("expected")
Units363 == StringUnits("label")
Units364 == StringUnits("labelUnavailable")
Units365 == StringUnits("leavesGap")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units361, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units362, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_4(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units362, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<>>)))
Objectjclcod4f_5(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units177), Ok(o.s, Str(<<>>))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_6(s, ctx) ==
  LET a1 == Objectjclcod4f_5(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units366 == <<4588, 55407, 8, 18>>
Calljclcod4f_7(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units360, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units366, Val(c), Undefined, Argumentsjclcod4f_6(c.s, ctx), Units360)
Memberjclcod4f_8(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units215), TRUE, Empty))
Units367 == <<4588, 55407, 8, 44>>
Units368 == StringUnits(".2s")
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units367, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units368)>>))
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units215, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_9(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units369 == <<4588, 55407, 9, 3>>
Calljclcod4f_12(s, ctx) ==
  LET c == LocalValue(s, 2, Units215) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units369, Val(c), Undefined, Argumentsnve86xys_372(c.s, ctx), Units215)
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units46, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units370 == <<4588, 55407, 10, 10>>
Calljclcod4f_14(s, ctx) ==
  LET c == LocalValue(s, 2, Units215) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units370, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units215)
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units361, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_14(t.s, ctx)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_10(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_12(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_15(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_16(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 157>>, naming |-> [naming |-> "static", sfi |-> Units363, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_17(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units363, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_17(l1.s, ctx, Str(Units363))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units371 == StringUnits("N/A")
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units362, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units371)))
Objectjclcod4f_20(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units177), Ok(o.s, Str(Units371))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == Objectjclcod4f_20(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units372 == <<4588, 55407, 15, 18>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units360, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units372, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units360)
Memberjclcod4f_23(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units215), TRUE, Empty))
Units373 == <<4588, 55407, 15, 47>>
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units373, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units368)>>))
Declarejclcod4f_25(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units215, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_24(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units374 == <<4588, 55407, 16, 3>>
Calljclcod4f_26(s, ctx) ==
  LET c == LocalValue(s, 1, Units215) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units374, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1000, m |-> <<>>, e |-> 0])>>), Units215)
Units375 == <<4588, 55407, 17, 10>>
Calljclcod4f_28(s, ctx) ==
  LET c == LocalValue(s, 1, Units215) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units375, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units215)
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units361, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_28(t.s, ctx)))
Statementsjclcod4f_30(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_19(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_25(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_26(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_29(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_30(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 158, 285>>, naming |-> [naming |-> "static", sfi |-> Units364, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units364, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_31(l1.s, ctx, Str(Units364))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_33(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units361, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units362, TRUE, <<>>))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 286, 308>>, naming |-> [naming |-> "static", sfi |-> Units365, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units365, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units365))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_33(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
        IN [s |-> e1.s, args |-> <<e1.v>>]
  IN FaultActionOf(s, <<108, 97, 98, 101, 108>>, converted, {}, a, "label throws: ", ", at model.ts:6")
label(value) == heap' \in ApplyTo(Step2, <<heap, value>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 97, 98, 101, 108, 85, 110, 97, 118, 97, 105, 108, 97, 98, 108, 101>>, converted, {}, a, "labelUnavailable throws: ", ", at model.ts:13")
labelUnavailable == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 101, 97, 118, 101, 115, 71, 97, 112>>, converted.args)
leavesGap == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ \E value \in {1000, 1000000, 1000000000} : label(value)
        \/ labelUnavailable
Spec == /\ Init
        /\ [][Next]_vars
====
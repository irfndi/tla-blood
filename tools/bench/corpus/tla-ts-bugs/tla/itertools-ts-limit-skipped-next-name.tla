---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 66
Units51 == StringUnits("values")
Units118 == StringUnits("0")
Units119 == StringUnits("1")
Units156 == StringUnits(",")
Units160 == StringUnits("Array")
Units164 == StringUnits("result")
Units342 == StringUnits("limit")
Units463 == StringUnits("tested")
Units464 == StringUnits("expected")
Units465 == StringUnits("twoNames")
Units466 == StringUnits("allNames")
Units467 == StringUnits("completeRoster")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units463, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units164, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units464, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units463, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Str(<<65, 100, 97>>))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units119), Ok(e1.s, Str(<<66, 111>>))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(<<50>>), Ok(e2.s, Str(<<67, 121>>))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Memberjclcod4f_7(s, ctx) ==
  LET r == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units51), TRUE, Empty))
Units468 == <<4588, 55407, 9, 37>>
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units468, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Units469 == StringUnits("names")
Declarejclcod4f_9(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units469, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_8(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units469) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>)
Units470 == <<4588, 55407, 10, 28>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units342, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units470, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units342)
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units471 == StringUnits("from")
Memberjclcod4f_13(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units160, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units471), TRUE, Empty))
Units472 == <<4588, 55407, 10, 23>>
Units473 == StringUnits("Array.from")
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units472, Val(c).f, Val(c).this, Argumentsjclcod4f_12(c.s, ctx), Units473)
Units474 == StringUnits("first")
Declarejclcod4f_15(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units474, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_14(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units469) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units475 == <<4588, 55407, 11, 31>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units475, Val(c).f, Val(c).this, Argumentsjclcod4f_16(c.s, ctx), Units473)
Argumentsjclcod4f_19(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units476 == StringUnits("concat")
Memberjclcod4f_20(s, ctx) ==
  LET r == LocalValue(s, 2, Units474) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units476), TRUE, Empty))
Units477 == <<4588, 55407, 11, 18>>
Units478 == StringUnits("first.concat")
Calljclcod4f_21(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_20(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units477, Val(c).f, Val(c).this, Argumentsjclcod4f_19(c.s, ctx), Units478)
Units479 == StringUnits("join")
Memberjclcod4f_22(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_21(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units479), TRUE, Empty))
Units480 == <<4588, 55407, 11, 44>>
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units480, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units156)>>))
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units164, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_23(t.s, ctx)))
Units481 == StringUnits("Ada,Bo,Cy")
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units464, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units481)))
Statementsjclcod4f_26(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_15(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_24(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_25(q4.s, ctx), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_26(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 197>>, naming |-> [naming |-> "static", sfi |-> Units465, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_27(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units465, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_27(l1.s, ctx, Str(Units465))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units482 == <<4588, 55407, 17, 37>>
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units482, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Declarejclcod4f_33(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units469, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_32(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units469) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>)
Units483 == <<4588, 55407, 18, 28>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units342, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units483, Val(c), Undefined, Argumentsjclcod4f_34(c.s, ctx), Units342)
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units484 == <<4588, 55407, 18, 23>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units484, Val(c).f, Val(c).this, Argumentsjclcod4f_36(c.s, ctx), Units473)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units474, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_38(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units485 == <<4588, 55407, 19, 31>>
Calljclcod4f_42(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units485, Val(c).f, Val(c).this, Argumentsjclcod4f_16(c.s, ctx), Units473)
Argumentsjclcod4f_43(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_42(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units486 == <<4588, 55407, 19, 18>>
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_20(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units486, Val(c).f, Val(c).this, Argumentsjclcod4f_43(c.s, ctx), Units478)
Memberjclcod4f_46(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_45(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units479), TRUE, Empty))
Units487 == <<4588, 55407, 19, 44>>
Calljclcod4f_47(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_46(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units487, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units156)>>))
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units164, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_47(t.s, ctx)))
Statementsjclcod4f_50(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_33(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_39(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_48(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_25(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_50(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 198, 394>>, naming |-> [naming |-> "static", sfi |-> Units466, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units466, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units466))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_53(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units463, TRUE, <<>>))
Binaryjclcod4f_54(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units164, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units464, TRUE, <<>>))
Logicaljclcod4f_55(s, ctx) ==
  LET r == Unaryjclcod4f_53(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_54(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 395, 430>>, naming |-> [naming |-> "static", sfi |-> Units467, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_56(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_57(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units467, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_56(l1.s, ctx, Str(Units467))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_55(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 119, 111, 78, 97, 109, 101, 115>>, converted, {})
twoNames == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 108, 108, 78, 97, 109, 101, 115>>, converted, {})
allNames == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 111, 109, 112, 108, 101, 116, 101, 82, 111, 115, 116, 101, 114>>, converted.args)
completeRoster == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ twoNames
        \/ allNames
Spec == /\ Init
        /\ [][Next]_vars
====
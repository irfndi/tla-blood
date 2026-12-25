---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units19 == StringUnits("0")
Units20 == StringUnits("1")
Units14 == StringUnits("diff")
Units21 == StringUnits("2")
Units9 == StringUnits("JSON")
Units10 == StringUnits("stringify")
Memberjclcod4f_7(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units10), TRUE, Empty))
Units12 == StringUnits("JSON.stringify")
Units16 == StringUnits("applyChangeset")
Units1 == StringUnits("tested")
Units2 == StringUnits("wanted")
Units3 == StringUnits("applied")
Units4 == StringUnits("applyDiff")
Units5 == StringUnits("applyNestedRemoval")
Units6 == StringUnits("applyNestedUpdate")
Units7 == StringUnits("applyReachesTarget")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units8 == StringUnits("after")
Argumentsjclcod4f_6(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units8) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units11 == <<4588, 55407, 9, 17>>
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units11, Val(c).f, Val(c).this, Argumentsjclcod4f_6(c.s, ctx), Units12)
Assignjclcod4f_9(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_8(t.s, ctx)))
Units13 == StringUnits("before")
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units13) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == LocalValue(a1.s, 2, Units8) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units15 == <<4588, 55407, 10, 51>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units14, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units15, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units14)
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units13) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_11(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units17 == <<4588, 55407, 10, 28>>
Calljclcod4f_13(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units16, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units17, Val(c), Undefined, Argumentsjclcod4f_12(c.s, ctx), Units16)
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units18 == <<4588, 55407, 10, 18>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units18, Val(c).f, Val(c).this, Argumentsjclcod4f_14(c.s, ctx), Units12)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_16(t.s, ctx)))
Statementsjclcod4f_18(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_17(q2.s, ctx), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_18(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 190>>, naming |-> [naming |-> "static", sfi |-> Units4, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_19(l1.s, ctx, Str(Units4))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_21(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units19), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units20), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units21), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Arrayjclcod4f_22(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units19), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Arrayjclcod4f_23(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units19), Arrayjclcod4f_21(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units20), Arrayjclcod4f_22(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units22 == StringUnits("rows")
Objectjclcod4f_24(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units22), Arrayjclcod4f_23(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Arrayjclcod4f_25(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units19), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Arrayjclcod4f_27(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units19), Arrayjclcod4f_25(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units20), Arrayjclcod4f_22(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Objectjclcod4f_28(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units22), Arrayjclcod4f_27(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == Objectjclcod4f_24(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_28(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units23 == <<4588, 55407, 13, 41>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units23, Val(c), Undefined, Argumentsjclcod4f_29(c.s, ctx), Units4)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 191, 255>>, naming |-> [naming |-> "static", sfi |-> Units5, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_31(l1.s, ctx, Str(Units5))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_37(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units19), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units20), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units21), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 9, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Arrayjclcod4f_39(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units19), Arrayjclcod4f_37(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units20), Arrayjclcod4f_22(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Objectjclcod4f_40(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units22), Arrayjclcod4f_39(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_41(s, ctx) ==
  LET a1 == Objectjclcod4f_24(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_40(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units24 == <<4588, 55407, 15, 40>>
Calljclcod4f_42(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units24, Val(c), Undefined, Argumentsjclcod4f_41(c.s, ctx), Units4)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 256, 326>>, naming |-> [naming |-> "static", sfi |-> Units6, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_43(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units6, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_43(l1.s, ctx, Str(Units6))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_45(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>))
Binaryjclcod4f_46(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units2, TRUE, <<>>))
Logicaljclcod4f_47(s, ctx) ==
  LET r == Unaryjclcod4f_45(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_46(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 327, 361>>, naming |-> [naming |-> "static", sfi |-> Units7, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units7, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units7))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_30(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == GetValueThen(Calljclcod4f_42(i.s, i.ctx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_47(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 112, 112, 108, 121, 78, 101, 115, 116, 101, 100, 82, 101, 109, 111, 118, 97, 108>>, converted, {})
applyNestedRemoval == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 112, 112, 108, 121, 78, 101, 115, 116, 101, 100, 85, 112, 100, 97, 116, 101>>, converted, {})
applyNestedUpdate == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<97, 112, 112, 108, 121, 82, 101, 97, 99, 104, 101, 115, 84, 97, 114, 103, 101, 116>>, converted.args)
applyReachesTarget == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ applyNestedRemoval
        \/ applyNestedUpdate
Spec == /\ Init
        /\ [][Next]_vars
====
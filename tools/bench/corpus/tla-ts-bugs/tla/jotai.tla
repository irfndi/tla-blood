---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units10 == StringUnits("atom")
Units3 == StringUnits("read")
Units15 == StringUnits("get")
Units21 == StringUnits("set")
Units26 == StringUnits("Error")
Units29 == StringUnits("splitAtom: index out of bounds for read")
Units9 == StringUnits("value")
Units20 == StringUnits("remove")
Units19 == StringUnits("type")
Units12 == StringUnits("splitAtom")
Units25 == StringUnits("error")
Units27 == StringUnits("message")
Units7 == StringUnits("store")
Units8 == StringUnits("0")
Units5 == StringUnits("createStore")
Units1 == StringUnits("readable")
Units2 == StringUnits("didRead")
Units4 == StringUnits("canStillRead")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, True)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Ifjclcod4f_4(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, Abrupt(r.s, Completion("return", Undefined, Empty))) ELSE Ok(r.s, Undefined)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units6 == <<4588, 55407, 10, 17>>
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units6, Val(c), Undefined, Ok(c.s, <<>>), Units5)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units7, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_6(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units8), LocalValue(a.s, 1, Units9)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units11 == <<4588, 55407, 11, 26>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units10, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units11, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units10)
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units13 == <<4588, 55407, 11, 16>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units12, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units13, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units12)
Units14 == StringUnits("list")
Declarejclcod4f_13(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units14, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_12(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == LocalValue(s, 4, Units14) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_15(s, ctx) ==
  LET r == LocalValue(s, 3, Units7) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units15), TRUE, Empty))
Units16 == <<4588, 55407, 12, 21>>
Units17 == StringUnits("store.get")
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units16, Val(c).f, Val(c).this, Argumentsjclcod4f_14(c.s, ctx), Units17)
Memberjclcod4f_17(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Units18 == StringUnits("row")
Declarejclcod4f_18(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units18, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Memberjclcod4f_17(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_19(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units19), Ok(o.s, Str(Units20))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units10), LocalValue(p1.s, 5, Units18)) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == LocalValue(s, 4, Units14) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_19(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Memberjclcod4f_21(s, ctx) ==
  LET r == LocalValue(s, 3, Units7) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units21), TRUE, Empty))
Units22 == <<4588, 55407, 13, 21>>
Units23 == StringUnits("store.set")
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units22, Val(c).f, Val(c).this, Argumentsjclcod4f_20(c.s, ctx), Units23)
Ifjclcod4f_23(s, ctx) ==
  LET r == LocalValue(s, 2, Units20) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, GetValueThen(Calljclcod4f_22(r.s, ctx))) ELSE Ok(r.s, Undefined)
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == LocalValue(s, 5, Units18) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units24 == <<4588, 55407, 15, 22>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units24, Val(c).f, Val(c).this, Argumentsjclcod4f_24(c.s, ctx), Units17)
Binaryjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", LocalValue(r.s, 1, Units9))
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_27(t.s, ctx))
Statementsjclcod4f_29(s, ctx) ==
  StatementResult(Assignjclcod4f_28(s, ctx), Empty)
Binaryjclcod4f_30(s, ctx) ==
  LET r == LocalValue(s, 6, Units25) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "instanceof", IdentifierValue(r.s, ctx.lex, Units26, TRUE, <<>>))
Unaryjclcod4f_31(s, ctx) ==
  UnaryThen("!", Binaryjclcod4f_30(s, ctx))
MemberValuejclcod4f_32(s, ctx, pos) ==
  LET r == LocalValue(s, 6, Units25) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units27), pos)
Units28 == <<4588, 55407, 17, 44>>
Binaryjclcod4f_33(s, ctx) ==
  LET r == MemberValuejclcod4f_32(s, ctx, Units28) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "!==", Ok(r.s, Str(Units29)))
Logicaljclcod4f_34(s, ctx) ==
  LET r == Unaryjclcod4f_31(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_33(r.s, ctx)
Ifjclcod4f_35(s, ctx) ==
  LET r == Logicaljclcod4f_34(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN UpdateEmptyThen(Undefined, ThrowAtThen(<<300734575, 1>>, LocalValue(r.s, 6, Units25))) ELSE Ok(r.s, Undefined)
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, False))
Statementsjclcod4f_37(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_35(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_36(q1.s, ctx), Val(q1))
Tryjclcod4f_38(s, ctx) ==
  LET r == Statementsjclcod4f_29(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_37(LocalInitialize(r.s, 6, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_39(s, ctx) ==
  LET q1 == StatementResult(Ifjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_5(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_7(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_13(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Declarejclcod4f_18(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Ifjclcod4f_23(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Tryjclcod4f_38(q6.s, ctx), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_39(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 453>>, naming |-> [naming |-> "static", sfi |-> Units3, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_40(l1.s, ctx, Str(Units3))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 454, 467>>, naming |-> [naming |-> "static", sfi |-> Units4, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units4))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == IdentifierValue(i.s, i.ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step3(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
            e2 == Convert2(e1.s, a[3])
        IN [s |-> e2.s, args |-> <<e1.v, e2.v>>]
  IN FaultActionOf(s, <<114, 101, 97, 100>>, converted, {})
read(value, remove) == heap' \in ApplyTo(Step3, <<heap, value, remove>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 97, 110, 83, 116, 105, 108, 108, 82, 101, 97, 100>>, converted.args)
canStillRead == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \E value \in {0, 1}, remove \in BOOLEAN : read(value, remove)
Spec == /\ Init
        /\ [][Next]_vars
====
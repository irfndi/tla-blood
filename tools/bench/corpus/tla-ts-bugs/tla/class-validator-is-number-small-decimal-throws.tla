---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 4
Units13 == StringUnits("maxDecimalPlaces")
Units28 == StringUnits("isNumber")
Units49 == StringUnits("constructor")
Units51 == StringUnits("tested")
Units52 == StringUnits("result")
Units53 == StringUnits("shortResult")
Units54 == StringUnits("didCheckShortDecimal")
Units55 == StringUnits("checkSmallDecimal")
Units56 == StringUnits("checkShortDecimal")
Units57 == StringUnits("countsDecimalPlaces")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units51, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units52, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units53, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units54, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_6(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units51, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Objectjclcod4f_7(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units13), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Units58 == <<5609, 9903, 27641, 26>>
Argumentsjclcod4f_8(s, ctx) ==
  LET a2 == Objectjclcod4f_7(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units58, e |-> -73]), Val(a2)>>)
Units59 == <<4588, 55407, 11, 21>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units28, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units59, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units28)
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units60 == StringUnits("String")
Units61 == <<4588, 55407, 11, 14>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units60, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units61, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units60)
Assignjclcod4f_12(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units52, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_11(t.s, ctx)))
Statementsjclcod4f_13(s, ctx) ==
  StatementResult(Assignjclcod4f_12(s, ctx), Empty)
Units62 == StringUnits("error")
MemberValuejclcod4f_14(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units62) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units49), pos)
Units63 == <<4588, 55407, 13, 20>>
Units64 == StringUnits("name")
MemberValuejclcod4f_15(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_14(s, ctx, Units63) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units64), pos)
Units65 == <<4588, 55407, 13, 32>>
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units52, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_15(t.s, ctx, Units65))
Statementsjclcod4f_17(s, ctx) ==
  StatementResult(Assignjclcod4f_16(s, ctx), Empty)
Tryjclcod4f_18(s, ctx) ==
  LET r == Statementsjclcod4f_13(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_17(LocalInitialize(r.s, 1, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Tryjclcod4f_18(q1.s, ctx), Val(q1))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_19(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 162>>, naming |-> [naming |-> "static", sfi |-> Units55, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units55, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units55))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units54, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Argumentsjclcod4f_24(s, ctx) ==
  LET a2 == Objectjclcod4f_7(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<1>>, e |-> -2]), Val(a2)>>)
Units66 == <<4588, 55407, 19, 24>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units28, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units66, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units28)
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units67 == <<4588, 55407, 19, 17>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units60, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units67, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units60)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units53, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Statementsjclcod4f_29(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_22(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_28(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 163, 267>>, naming |-> [naming |-> "static", sfi |-> Units56, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_30(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units56, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_30(l1.s, ctx, Str(Units56))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_32(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units51, TRUE, <<>>))
Units68 == StringUnits("false")
Binaryjclcod4f_33(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units52, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units68)))
Logicaljclcod4f_34(s, ctx) ==
  LET r == Unaryjclcod4f_32(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_33(r.s, ctx)
Unaryjclcod4f_35(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units54, TRUE, <<>>))
Units69 == StringUnits("true")
Binaryjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units53, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units69)))
Logicaljclcod4f_37(s, ctx) ==
  LET r == Unaryjclcod4f_35(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_36(r.s, ctx)
Logicaljclcod4f_38(s, ctx) ==
  LET r == Logicaljclcod4f_34(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_37(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 268, 359>>, naming |-> [naming |-> "static", sfi |-> Units57, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units57, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units57))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_29(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_38(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 109, 97, 108, 108, 68, 101, 99, 105, 109, 97, 108>>, converted, {}, a, "checkSmallDecimal throws: ", ", at model.ts:8")
checkSmallDecimal == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 83, 104, 111, 114, 116, 68, 101, 99, 105, 109, 97, 108>>, converted, {}, a, "checkShortDecimal throws: ", ", at model.ts:17")
checkShortDecimal == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 111, 117, 110, 116, 115, 68, 101, 99, 105, 109, 97, 108, 80, 108, 97, 99, 101, 115>>, converted.args)
countsDecimalPlaces == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkSmallDecimal
        \/ checkShortDecimal
Spec == /\ Init
        /\ [][Next]_vars
====
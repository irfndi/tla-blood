---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 17
Units36 == StringUnits("xVals")
Units37 == StringUnits("yVals")
Units38 == StringUnits("weights")
Units93 == StringUnits("smooth")
Units191 == StringUnits("tested")
Units192 == StringUnits("result")
Units193 == StringUnits("expected")
Units194 == StringUnits("frameNine")
Units195 == StringUnits("frameEight")
Units196 == StringUnits("preservesPosition")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units191, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units192, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units193, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units191, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units197 == StringUnits("0")
Units198 == StringUnits("1")
Units199 == StringUnits("2")
Units200 == StringUnits("3")
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units197), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units198), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units199), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 9, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units200), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 25, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units197), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units198), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units199), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units200), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units197), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units198), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units199), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units200), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Objectjclcod4f_9(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units36), Arrayjclcod4f_6(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units37), Arrayjclcod4f_7(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units38), Arrayjclcod4f_8(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == Objectjclcod4f_9(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units201 == <<4588, 55407, 9, 19>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units93, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units201, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units93)
Memberjclcod4f_12(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units202 == StringUnits("String")
Units203 == <<4588, 55407, 9, 12>>
Calljclcod4f_14(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units202, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units203, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units202)
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units192, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_14(t.s, ctx)))
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units193, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units200)))
Statementsjclcod4f_17(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_15(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_16(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 142>>, naming |-> [naming |-> "static", sfi |-> Units194, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_18(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units194, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_18(l1.s, ctx, Str(Units194))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_21(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units197), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units198), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units199), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units200), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 25, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Objectjclcod4f_24(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units36), Arrayjclcod4f_21(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units37), Arrayjclcod4f_7(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units38), Arrayjclcod4f_8(p2.s, ctx)) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Argumentsjclcod4f_25(s, ctx) ==
  LET a1 == Objectjclcod4f_24(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units204 == <<4588, 55407, 15, 19>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units93, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units204, Val(c), Undefined, Argumentsjclcod4f_25(c.s, ctx), Units93)
Memberjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units205 == <<4588, 55407, 15, 12>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units202, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units205, Val(c), Undefined, Argumentsjclcod4f_28(c.s, ctx), Units202)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units192, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_30(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_16(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 143, 284>>, naming |-> [naming |-> "static", sfi |-> Units195, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units195, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units195))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_35(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units191, TRUE, <<>>))
Binaryjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units192, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units193, TRUE, <<>>))
Logicaljclcod4f_37(s, ctx) ==
  LET r == Unaryjclcod4f_35(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_36(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 285, 320>>, naming |-> [naming |-> "static", sfi |-> Units196, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units196, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units196))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_17(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_32(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_37(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 114, 97, 109, 101, 78, 105, 110, 101>>, converted, {}, a, "frameNine throws: ", ", at model.ts:7")
frameNine == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 114, 97, 109, 101, 69, 105, 103, 104, 116>>, converted, {}, a, "frameEight throws: ", ", at model.ts:13")
frameEight == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<112, 114, 101, 115, 101, 114, 118, 101, 115, 80, 111, 115, 105, 116, 105, 111, 110>>, converted.args)
preservesPosition == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ frameNine
        \/ frameEight
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 167
Units219 == StringUnits("offset")
Units242 == StringUnits("circle2")
Units257 == StringUnits("String")
Units323 == StringUnits("0")
Units324 == StringUnits("1")
Unarynve86xys_793(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Arraynve86xys_1392(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units323), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units324), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units859 == StringUnits("tested")
Units860 == StringUnits("result")
Units861 == StringUnits("expected")
Units862 == StringUnits("numericInset")
Units863 == StringUnits("callbackInset")
Units864 == StringUnits("onInsetCircle")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units859, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units860, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units861, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_7(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units219), Unarynve86xys_793(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == Arraynve86xys_1392(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a3 == Objectjclcod4f_7(a1.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Val(a3)>>)
Units865 == <<4588, 55407, 8, 18>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units242, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units865, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units242)
Units866 == StringUnits("circle")
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units866, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_9(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units859, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_12(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units323), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units324), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == Arrayjclcod4f_12(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units867 == <<4588, 55407, 10, 19>>
Calljclcod4f_14(s, ctx) ==
  LET c == LocalValue(s, 1, Units866) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units867, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units866)
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_14(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units868 == <<4588, 55407, 10, 12>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units257, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units868, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units257)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units860, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_16(t.s, ctx)))
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units861, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units323)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_10(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_17(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_18(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_19(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 132>>, naming |-> [naming |-> "static", sfi |-> Units862, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units862, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units862))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 187, 194>>, naming |-> [naming |-> "static", sfi |-> Units219, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_24(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Objectjclcod4f_25(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units219), Arrowjclcod4f_24(o.s, ctx, Str(Units219))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == Arraynve86xys_1392(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a3 == Objectjclcod4f_25(a1.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Val(a3)>>)
Units869 == <<4588, 55407, 15, 18>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units242, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units869, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units242)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units866, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_27(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units870 == <<4588, 55407, 17, 19>>
Calljclcod4f_32(s, ctx) ==
  LET c == LocalValue(s, 1, Units866) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units870, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units866)
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_32(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units871 == <<4588, 55407, 17, 12>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units257, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units871, Val(c), Undefined, Argumentsjclcod4f_33(c.s, ctx), Units257)
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units860, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_34(t.s, ctx)))
Statementsjclcod4f_37(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_28(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_35(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_18(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_37(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 133, 270>>, naming |-> [naming |-> "static", sfi |-> Units863, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units863, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units863))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_40(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units859, TRUE, <<>>))
Binaryjclcod4f_41(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units860, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units861, TRUE, <<>>))
Logicaljclcod4f_42(s, ctx) ==
  LET r == Unaryjclcod4f_40(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_41(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 271, 306>>, naming |-> [naming |-> "static", sfi |-> Units864, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_43(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units864, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_43(l1.s, ctx, Str(Units864))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Unarynve86xys_793(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_42(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 117, 109, 101, 114, 105, 99, 73, 110, 115, 101, 116>>, converted, {})
numericInset == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 97, 108, 108, 98, 97, 99, 107, 73, 110, 115, 101, 116>>, converted, {})
callbackInset == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<111, 110, 73, 110, 115, 101, 116, 67, 105, 114, 99, 108, 101>>, converted.args)
onInsetCircle == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ numericInset
        \/ callbackInset
Spec == /\ Init
        /\ [][Next]_vars
====
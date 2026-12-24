---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 7
Units1 == StringUnits("sourceX")
Units2 == StringUnits("sourceY")
Units3 == StringUnits("targetX")
Units4 == StringUnits("targetY")
Units26 == StringUnits("stepPosition")
Units184 == <<1>>
Units201 == StringUnits("getSmoothStepPath")
Objectjclcod4f_1(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units2), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units3), Ok(p2.s, Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p3) THEN p3 ELSE
  LET p4 == CreateDataThen(Val(o), Str(Units4), LocalValue(p3.s, 1, Units4)) IN IF IsAbrupt(p4) THEN p4 ELSE
  LET p5 == CreateDataThen(Val(o), Str(Units26), LocalValue(p4.s, 2, Units26)) IN IF IsAbrupt(p5) THEN p5 ELSE
  Ok(p5.s, Val(o))
Argumentsjclcod4f_2(s, ctx) ==
  LET a1 == Objectjclcod4f_1(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units234 == <<4588, 55407, 8, 16>>
Calljclcod4f_3(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units201, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units234, Val(c), Undefined, Argumentsjclcod4f_2(c.s, ctx), Units201)
Units235 == StringUnits("edge")
Declarejclcod4f_4(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units235, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_3(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units236 == StringUnits("tested")
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units236, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 3, Units235) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units237 == StringUnits("String")
Units238 == <<4588, 55407, 10, 12>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units237, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units238, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units237)
Binaryjclcod4f_9(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(<<47>>)))
Memberjclcod4f_10(s, ctx) ==
  LET r == LocalValue(s, 3, Units235) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units239 == <<4588, 55407, 10, 36>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units237, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units239, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units237)
Binaryjclcod4f_13(s, ctx) ==
  LET r == Binaryjclcod4f_9(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", GetValueThen(Calljclcod4f_12(r.s, ctx)))
Units240 == StringUnits("result")
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units240, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_13(t.s, ctx))
Units241 == StringUnits("expected")
Units242 == StringUnits("60/60")
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units241, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units242)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_5(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_14(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_15(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_16(s, bodyCtx)
Units243 == StringUnits("route")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 245>>, naming |-> [naming |-> "static", sfi |-> Units243, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_17(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units243), <<>>), "FunctionDeclaration", f.v), f.v)
Units244 == StringUnits("quarterStep")
Units245 == StringUnits("middleStep")
Units246 == StringUnits("labelOffset")
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units236, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units240, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units241, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units247 == <<4588, 55407, 14, 36>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units243, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units247, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 200, m |-> <<>>, e |-> 0]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units184, e |-> -2])>>), Units243)
Statementsjclcod4f_23(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_22(s, ctx)), Empty)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 246, 272>>, naming |-> [naming |-> "static", sfi |-> Units244, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_24(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units244, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_24(l1.s, ctx, Str(Units244))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units248 == <<4588, 55407, 15, 35>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units243, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units248, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 120, m |-> <<>>, e |-> 0]), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units184, e |-> -1])>>), Units243)
Statementsjclcod4f_27(s, ctx) ==
  StatementResult(GetValueThen(Calljclcod4f_26(s, ctx)), Empty)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 273, 298>>, naming |-> [naming |-> "static", sfi |-> Units245, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_28(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units245, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_28(l1.s, ctx, Str(Units245))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_30(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units236, TRUE, <<>>))
Binaryjclcod4f_31(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units240, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units241, TRUE, <<>>))
Logicaljclcod4f_32(s, ctx) ==
  LET r == Unaryjclcod4f_30(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_31(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 299, 334>>, naming |-> [naming |-> "static", sfi |-> Units246, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units246, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units246))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_23(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_27(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_32(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<113, 117, 97, 114, 116, 101, 114, 83, 116, 101, 112>>, converted, {})
quarterStep == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 105, 100, 100, 108, 101, 83, 116, 101, 112>>, converted, {})
middleStep == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 97, 98, 101, 108, 79, 102, 102, 115, 101, 116>>, converted.args)
labelOffset == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ quarterStep
        \/ middleStep
Spec == /\ Init
        /\ [][Next]_vars
====
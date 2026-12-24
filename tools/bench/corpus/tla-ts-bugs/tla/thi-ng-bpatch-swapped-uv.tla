---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 66
Units48 == StringUnits("bpatchFromQuad")
Units138 == StringUnits("0")
Units139 == StringUnits("1")
Units140 == StringUnits("2")
Units141 == StringUnits("3")
Units205 == StringUnits("expected")
Units232 == StringUnits("p")
Units256 == StringUnits("unmapPoint")
Units274 == StringUnits("tested")
Units275 == StringUnits("result")
Units276 == StringUnits("rightCorner")
Units277 == StringUnits("origin")
Units278 == StringUnits("pointMatches")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units274, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units275, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units205, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_5(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units138), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units139), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units138), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units139), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units138), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units139), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units138), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units139), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units138), Arrayjclcod4f_5(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units139), Arrayjclcod4f_6(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units140), Arrayjclcod4f_7(e2.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units141), Arrayjclcod4f_8(e3.s, ctx)) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == Arrayjclcod4f_9(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units279 == <<4588, 55407, 8, 13>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units48, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units279, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units48)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units232, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_11(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units274, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_14(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units138), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units139), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == Arrayjclcod4f_14(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_16(s, ctx) ==
  LET r == LocalValue(s, 1, Units232) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units256), TRUE, Empty))
Units280 == <<4588, 55407, 10, 14>>
Units281 == StringUnits("p.unmapPoint")
Calljclcod4f_17(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_16(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units280, Val(c).f, Val(c).this, Argumentsjclcod4f_15(c.s, ctx), Units281)
Units282 == StringUnits("join")
Memberjclcod4f_18(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_17(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units282), TRUE, Empty))
Units283 == <<4588, 55407, 10, 32>>
Units284 == StringUnits(",")
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units283, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units284)>>))
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units275, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_19(t.s, ctx)))
Units285 == StringUnits("12,0")
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units205, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units285)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_12(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_13(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_20(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_21(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 146>>, naming |-> [naming |-> "static", sfi |-> Units276, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units276, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_23(l1.s, ctx, Str(Units276))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units286 == <<4588, 55407, 15, 13>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units48, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units286, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units48)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units232, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_31(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_35(s, ctx) ==
  LET a1 == Arrayjclcod4f_5(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units287 == <<4588, 55407, 17, 14>>
Calljclcod4f_37(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_16(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units287, Val(c).f, Val(c).this, Argumentsjclcod4f_35(c.s, ctx), Units281)
Memberjclcod4f_38(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_37(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units282), TRUE, Empty))
Units288 == <<4588, 55407, 17, 32>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units288, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units284)>>))
Assignjclcod4f_40(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units275, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_39(t.s, ctx)))
Assignjclcod4f_41(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units205, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<48, 44, 48>>)))
Statementsjclcod4f_42(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_32(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_13(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_40(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_41(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_42(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 147, 291>>, naming |-> [naming |-> "static", sfi |-> Units277, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_43(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units277, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_43(l1.s, ctx, Str(Units277))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_45(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units274, TRUE, <<>>))
Binaryjclcod4f_46(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units275, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units205, TRUE, <<>>))
Logicaljclcod4f_47(s, ctx) ==
  LET r == Unaryjclcod4f_45(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_46(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 292, 327>>, naming |-> [naming |-> "static", sfi |-> Units278, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units278, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units278))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_47(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 105, 103, 104, 116, 67, 111, 114, 110, 101, 114>>, converted, {})
rightCorner == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 114, 105, 103, 105, 110>>, converted, {})
origin == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<112, 111, 105, 110, 116, 77, 97, 116, 99, 104, 101, 115>>, converted.args)
pointMatches == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ rightCorner
        \/ origin
Spec == /\ Init
        /\ [][Next]_vars
====
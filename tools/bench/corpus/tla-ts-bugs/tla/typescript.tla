---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units2 == StringUnits("path")
Argumentsjclcod4f_2(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units2) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units12 == StringUnits("..")
Units3 == StringUnits("normalizePath")
Units6 == StringUnits("endsWith")
Memberjclcod4f_5(s, ctx) ==
  LET r == LocalValue(s, 1, Units2) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units6), TRUE, Empty))
Units8 == StringUnits("path.endsWith")
Units1 == StringUnits("input")
Assignjclcod4f_1(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units2))
Units4 == <<4588, 55407, 9, 12>>
Calljclcod4f_3(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units3, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4, Val(c), Undefined, Argumentsjclcod4f_2(c.s, ctx), Units3)
Units5 == StringUnits("actual")
Assignjclcod4f_4(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_3(t.s, ctx)))
Units7 == <<4588, 55407, 10, 19>>
Calljclcod4f_6(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_5(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units7, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<98>>)>>), Units8)
Units9 == <<4588, 55407, 10, 49>>
Units10 == StringUnits("../../..")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_5(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units10)>>), Units8)
Units11 == StringUnits("../..")
Conditionaljclcod4f_9(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units11)) ELSE Ok(r.s, Str(Units12))
Units13 == StringUnits("../b")
Conditionaljclcod4f_10(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units13)) ELSE Conditionaljclcod4f_9(r.s, ctx)
Units14 == StringUnits("expected")
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units14, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_10(t.s, ctx))
Statementsjclcod4f_12(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_1(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_4(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_11(q2.s, ctx), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_12(s, bodyCtx)
Units15 == StringUnits("normalize")
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 225>>, naming |-> [naming |-> "static", sfi |-> Units15, inferred |-> Empty], bare |-> TRUE]
Instantiatejclcod4f_13(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units15), <<>>), "FunctionDeclaration", f.v), f.v)
Binaryjclcod4f_14(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(<<>>)))
Binaryjclcod4f_15(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units14, TRUE, <<>>))
Logicaljclcod4f_16(s, ctx) ==
  LET r == Binaryjclcod4f_14(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_15(r.s, ctx)
Statementsjclcod4f_17(s, ctx) ==
  StatementResult(ReturnValueThen(Logicaljclcod4f_16(s, ctx)), Empty)
Units16 == StringUnits("retainsUnresolvedParentSegments")
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 226, 326>>, naming |-> [naming |-> "static", sfi |-> Units16, inferred |-> Empty], bare |-> FALSE]
Instantiatejclcod4f_18(s, ctx) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, FALSE, ctx.lex, ctx.priv) IN Ok(GiveFunctionPrototype(SetFunctionName(f.s, f.v, Str(Units16), <<>>), "FunctionDeclaration", f.v), f.v)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units14, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_17(i.s, i.ctx)
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
        IN [s |-> e1.s, args |-> <<e1.v>>]
  IN FaultActionOf(s, <<110, 111, 114, 109, 97, 108, 105, 122, 101>>, converted, {})
normalize(path) == heap' \in ApplyTo(Step2, <<heap, path>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 116, 97, 105, 110, 115, 85, 110, 114, 101, 115, 111, 108, 118, 101, 100, 80, 97, 114, 101, 110, 116, 83, 101, 103, 109, 101, 110, 116, 115>>, converted.args)
retainsUnresolvedParentSegments == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \E path \in {"a/../../b", "a/../..", "a/../../..", "./a/../../b"} : normalize(path)
Spec == /\ Init
        /\ [][Next]_vars
====
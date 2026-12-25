---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 24
Units224 == StringUnits("separator")
Units255 == StringUnits("parameterize")
Units409 == StringUnits("text")
Units410 == StringUnits("expected")
Units411 == StringUnits("run")
Units412 == StringUnits("checkPlusSeparator")
Units413 == StringUnits("checkUnderscoreSeparator")
Units414 == StringUnits("acceptsDocumentedSeparator")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units409, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units410, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_4(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units224), LocalValue(o.s, 1, Units224)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Units415 == StringUnits("Donald E. Knuth")
Argumentsjclcod4f_5(s, ctx) ==
  LET a2 == Objectjclcod4f_4(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units415), Val(a2)>>)
Units416 == <<4588, 55407, 8, 12>>
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units255, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units416, Val(c), Undefined, Argumentsjclcod4f_5(c.s, ctx), Units255)
Statementsjclcod4f_7(s, ctx) ==
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_6(s, ctx))), Empty)
Units417 == StringUnits("error")
Units418 == StringUnits("name")
MemberValuejclcod4f_8(s, ctx, pos) ==
  LET r == LocalValue(s, 2, Units417) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units418), pos)
Units419 == StringUnits("threw ")
Units420 == <<4588, 55407, 10, 40>>
Binaryjclcod4f_9(s, ctx) ==
  LET r == Ok(s, Str(Units419)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", MemberValuejclcod4f_8(r.s, ctx, Units420))
Statementsjclcod4f_10(s, ctx) ==
  StatementResult(ReturnValueThen(Binaryjclcod4f_9(s, ctx)), Empty)
Tryjclcod4f_11(s, ctx) ==
  LET r == Statementsjclcod4f_7(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_10(LocalInitialize(r.s, 2, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_12(s, ctx) ==
  StatementResult(Tryjclcod4f_11(s, ctx), Empty)
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_12(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 162>>, naming |-> [naming |-> "static", sfi |-> Units411, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_13(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units411, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_13(l1.s, ctx, Str(Units411))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units421 == <<4588, 55407, 15, 10>>
Calljclcod4f_15(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units411, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units421, Val(c), Undefined, Ok(c.s, <<Str(<<43>>)>>), Units411)
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units409, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_15(t.s, ctx)))
Units422 == StringUnits("donald+e+knuth")
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units410, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units422)))
Statementsjclcod4f_18(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_16(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_17(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 163, 221>>, naming |-> [naming |-> "static", sfi |-> Units412, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units412, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_19(l1.s, ctx, Str(Units412))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units423 == <<4588, 55407, 20, 10>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units411, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units423, Val(c), Undefined, Ok(c.s, <<Str(<<95>>)>>), Units411)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units409, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_21(t.s, ctx)))
Units424 == StringUnits("donald_e_knuth")
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units410, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units424)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_22(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_23(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 222, 280>>, naming |-> [naming |-> "static", sfi |-> Units413, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units413, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units413))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_27(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units409, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units410, TRUE, <<>>))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 281, 303>>, naming |-> [naming |-> "static", sfi |-> Units414, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_28(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units414, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_28(l1.s, ctx, Str(Units414))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_18(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_24(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_27(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 80, 108, 117, 115, 83, 101, 112, 97, 114, 97, 116, 111, 114>>, converted, {}, a, "checkPlusSeparator throws: ", ", at model.ts:14")
checkPlusSeparator == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 85, 110, 100, 101, 114, 115, 99, 111, 114, 101, 83, 101, 112, 97, 114, 97, 116, 111, 114>>, converted, {}, a, "checkUnderscoreSeparator throws: ", ", at model.ts:19")
checkUnderscoreSeparator == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<97, 99, 99, 101, 112, 116, 115, 68, 111, 99, 117, 109, 101, 110, 116, 101, 100, 83, 101, 112, 97, 114, 97, 116, 111, 114>>, converted.args)
acceptsDocumentedSeparator == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkPlusSeparator
        \/ checkUnderscoreSeparator
Spec == /\ Init
        /\ [][Next]_vars
====
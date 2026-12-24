---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units6 == StringUnits("2")
Units7 == StringUnits("3")
Unaryjclcod4f_2(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units8 == StringUnits("compare")
Units1 == StringUnits("order")
Units2 == StringUnits("compareNext")
Units3 == StringUnits("ordersNumbers")
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Unaryjclcod4f_2(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units4 == StringUnits("1.0.0-")
Units5 == StringUnits("prefix")
Binaryjclcod4f_4(s, ctx) ==
  LET r == Ok(s, Str(Units4)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 1, Units5))
Binaryjclcod4f_5(s, ctx) ==
  LET r == Binaryjclcod4f_4(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units6)))
Binaryjclcod4f_7(s, ctx) ==
  LET r == Binaryjclcod4f_4(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Str(Units7)))
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == Binaryjclcod4f_5(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Binaryjclcod4f_7(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units9 == <<4588, 55407, 6, 11>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units8, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units8)
Assignjclcod4f_10(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_9(t.s, ctx)))
Statementsjclcod4f_11(s, ctx) ==
  StatementResult(Assignjclcod4f_10(s, ctx), Empty)
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_11(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 109>>, naming |-> [naming |-> "static", sfi |-> Units2, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_12(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_12(l1.s, ctx, Str(Units2))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_14(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE RelationalRightThen(Val(r), "<", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 110, 124>>, naming |-> [naming |-> "static", sfi |-> Units3, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_15(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_15(l1.s, ctx, Str(Units3))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_14(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
        IN [s |-> e1.s, args |-> <<e1.v>>]
  IN FaultActionOf(s, <<99, 111, 109, 112, 97, 114, 101, 78, 101, 120, 116>>, converted, {})
compareNext(prefix) == heap' \in ApplyTo(Step2, <<heap, prefix>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<111, 114, 100, 101, 114, 115, 78, 117, 109, 98, 101, 114, 115>>, converted.args)
ordersNumbers == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \E prefix \in {"1", "900719925474099"} : compareNext(prefix)
Spec == /\ Init
        /\ [][Next]_vars
====
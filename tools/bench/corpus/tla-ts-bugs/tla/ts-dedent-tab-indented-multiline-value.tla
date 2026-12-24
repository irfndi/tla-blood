---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 6
TemplateBasejclcod4f == 0
Units73 == StringUnits("dedent")
Units74 == StringUnits("tested")
Units75 == StringUnits("text")
Units76 == StringUnits("spaced")
Units77 == StringUnits("didDedentSpaces")
Units78 == StringUnits("dedentTabs")
Units79 == StringUnits("dedentSpaces")
Units80 == StringUnits("reindentsTabbedValue")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units74, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units75, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_6(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units74, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units81 == StringUnits("block")
Units82 == StringUnits("FOO\nBAR")
Declarejclcod4f_7(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units81, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(Units82))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units81) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units83 == StringUnits("\n\tIF\n\t\t")
Units84 == StringUnits("\n\tEND;\n")
Units85 == StringUnits("\n\\tIF\n\\t\\t")
Units86 == StringUnits("\n\\tEND;\n")
Units87 == <<4588, 55407, 11, 10>>
Taggedjclcod4f_9(s, ctx) ==
  LET r == ResolveBinding(s, ctx, Units73, TRUE) IN IF IsAbrupt(r) THEN r ELSE
  LET f == GetValue(r.s, Val(r)) IN IF IsAbrupt(f) THEN f ELSE
  LET object == GetTemplateObject(f.s, <<0, TemplateBasejclcod4f + 1>>, [TemplateCookedList |-> <<Units83, Units84>>, TemplateRawList |-> <<Units85, Units86>>]) IN
  LET a == Argumentsjclcod4f_8(object.s, ctx) IN IF IsAbrupt(a) THEN a ELSE
  CallArgumentsAt(Units87, Val(f), CallThisValue(object.s, Val(r)), Ok(a.s, <<Val(object)>> \o Val(a)))
Assignjclcod4f_10(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units75, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Taggedjclcod4f_9(t.s, ctx))
Statementsjclcod4f_11(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_10(q2.s, ctx), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_11(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 99>>, naming |-> [naming |-> "static", sfi |-> Units78, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_12(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_13(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units78, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_12(l1.s, ctx, Str(Units78))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units77, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units88 == StringUnits("\n  IF\n    ")
Units89 == StringUnits("\n  END;\n")
Units90 == <<4588, 55407, 21, 12>>
Taggedjclcod4f_17(s, ctx) ==
  LET r == ResolveBinding(s, ctx, Units73, TRUE) IN IF IsAbrupt(r) THEN r ELSE
  LET f == GetValue(r.s, Val(r)) IN IF IsAbrupt(f) THEN f ELSE
  LET object == GetTemplateObject(f.s, <<0, TemplateBasejclcod4f + 2>>, [TemplateCookedList |-> <<Units88, Units89>>, TemplateRawList |-> <<Units88, Units89>>]) IN
  LET a == Argumentsjclcod4f_8(object.s, ctx) IN IF IsAbrupt(a) THEN a ELSE
  CallArgumentsAt(Units90, Val(f), CallThisValue(object.s, Val(r)), Ok(a.s, <<Val(object)>> \o Val(a)))
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units76, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Taggedjclcod4f_17(t.s, ctx))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_14(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_19(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 100, 209>>, naming |-> [naming |-> "static", sfi |-> Units79, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units79, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units79))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_22(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units74, TRUE, <<>>))
Units91 == StringUnits("IF\n\tFOO\n\tBAR\nEND;")
Binaryjclcod4f_23(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units75, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units91)))
Logicaljclcod4f_24(s, ctx) ==
  LET r == Unaryjclcod4f_22(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_23(r.s, ctx)
Unaryjclcod4f_25(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units77, TRUE, <<>>))
Units92 == StringUnits("IF\n  FOO\n  BAR\nEND;")
Binaryjclcod4f_26(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units76, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units92)))
Logicaljclcod4f_27(s, ctx) ==
  LET r == Unaryjclcod4f_25(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_26(r.s, ctx)
Logicaljclcod4f_28(s, ctx) ==
  LET r == Logicaljclcod4f_24(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_27(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 210, 326>>, naming |-> [naming |-> "static", sfi |-> Units80, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units80, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units80))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_28(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 101, 100, 101, 110, 116, 84, 97, 98, 115>>, converted, {}, a, "dedentTabs throws: ", ", at model.ts:8")
dedentTabs == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 101, 100, 101, 110, 116, 83, 112, 97, 99, 101, 115>>, converted, {}, a, "dedentSpaces throws: ", ", at model.ts:18")
dedentSpaces == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 105, 110, 100, 101, 110, 116, 115, 84, 97, 98, 98, 101, 100, 86, 97, 108, 117, 101>>, converted.args)
reindentsTabbedValue == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ dedentTabs
        \/ dedentSpaces
Spec == /\ Init
        /\ [][Next]_vars
====
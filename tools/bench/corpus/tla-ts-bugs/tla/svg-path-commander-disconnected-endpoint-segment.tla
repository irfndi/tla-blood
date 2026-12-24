---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 62
Units69 == StringUnits("getSegmentOfPoint")
Units81 == StringUnits("x")
Units82 == StringUnits("y")
Units102 == StringUnits("1")
Units416 == StringUnits("String")
Units447 == StringUnits("index")
Units867 == StringUnits("tested")
Units868 == StringUnits("result")
Units869 == StringUnits("expected")
Units870 == StringUnits("disconnected")
Units871 == StringUnits("singleStroke")
Units872 == StringUnits("containsEndpoint")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units867, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units868, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units869, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units867, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units81), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units82), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Units873 == StringUnits("M0 0L10 0M30 0L40 0")
Argumentsjclcod4f_7(s, ctx) ==
  LET a2 == Objectjclcod4f_6(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units873), Val(a2)>>)
Units874 == <<4588, 55407, 9, 19>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units69, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units874, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units69)
MemberValuejclcod4f_9(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units447), pos)
Units875 == <<4588, 55407, 9, 77>>
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == MemberValuejclcod4f_9(s, ctx, Units875) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units876 == <<4588, 55407, 9, 12>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units416, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units876, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units416)
Assignjclcod4f_12(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units868, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_11(t.s, ctx)))
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units869, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units102)))
Statementsjclcod4f_14(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_12(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_13(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 128>>, naming |-> [naming |-> "static", sfi |-> Units870, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_15(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units870, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_15(l1.s, ctx, Str(Units870))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units877 == StringUnits("M0 0L10 0")
Argumentsjclcod4f_19(s, ctx) ==
  LET a2 == Objectjclcod4f_6(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units877), Val(a2)>>)
Units878 == <<4588, 55407, 15, 19>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units69, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units878, Val(c), Undefined, Argumentsjclcod4f_19(c.s, ctx), Units69)
MemberValuejclcod4f_21(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_20(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units447), pos)
Units879 == <<4588, 55407, 15, 67>>
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == MemberValuejclcod4f_21(s, ctx, Units879) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units880 == <<4588, 55407, 15, 12>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units416, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units880, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units416)
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units868, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_23(t.s, ctx)))
Statementsjclcod4f_26(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_24(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_13(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 129, 246>>, naming |-> [naming |-> "static", sfi |-> Units871, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_27(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units871, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_27(l1.s, ctx, Str(Units871))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_29(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units867, TRUE, <<>>))
Binaryjclcod4f_30(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units868, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units869, TRUE, <<>>))
Logicaljclcod4f_31(s, ctx) ==
  LET r == Unaryjclcod4f_29(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_30(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 247, 282>>, naming |-> [naming |-> "static", sfi |-> Units872, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units872, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_32(l1.s, ctx, Str(Units872))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_14(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_26(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_31(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 105, 115, 99, 111, 110, 110, 101, 99, 116, 101, 100>>, converted, {})
disconnected == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 105, 110, 103, 108, 101, 83, 116, 114, 111, 107, 101>>, converted, {})
singleStroke == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 111, 110, 116, 97, 105, 110, 115, 69, 110, 100, 112, 111, 105, 110, 116>>, converted.args)
containsEndpoint == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ disconnected
        \/ singleStroke
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 19
Units37 == StringUnits("fromDMS")
Units38 == StringUnits("toDMS")
Units93 == StringUnits("tested")
Units94 == StringUnits("result")
Units95 == StringUnits("expected")
Units96 == StringUnits("clockwise")
Units97 == StringUnits("counterclockwise")
Units98 == StringUnits("rotationPreserved")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units93, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units94, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units95, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units93, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units99 == <<147>>
Unaryjclcod4f_6(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units99, e |-> -1])))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Unaryjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units100 == <<4588, 55407, 9, 30>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units38, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units100, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units38)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a1i == GetIteratorSpread(a1.s, Val(a1)) IN IF IsAbrupt(a1i) THEN a1i ELSE
  LET a1l == IteratorToList(a1i.s, Val(a1i), <<>>) IN IF IsAbrupt(a1l) THEN a1l ELSE
  Ok(a1l.s, Val(a1l))
Units101 == <<4588, 55407, 9, 19>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units37, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units101, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units37)
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units102 == StringUnits("String")
Units103 == <<4588, 55407, 9, 12>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units102, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units103, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units102)
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units94, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_12(t.s, ctx)))
Units104 == StringUnits("-73.5")
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units95, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units104)))
Statementsjclcod4f_15(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_13(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_14(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 93>>, naming |-> [naming |-> "static", sfi |-> Units96, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_16(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units96, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_16(l1.s, ctx, Str(Units96))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units105 == <<4588, 55407, 15, 30>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units38, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units105, Val(c), Undefined, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units99, e |-> -1])>>), Units38)
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_19(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a1i == GetIteratorSpread(a1.s, Val(a1)) IN IF IsAbrupt(a1i) THEN a1i ELSE
  LET a1l == IteratorToList(a1i.s, Val(a1i), <<>>) IN IF IsAbrupt(a1l) THEN a1l ELSE
  Ok(a1l.s, Val(a1l))
Units106 == <<4588, 55407, 15, 19>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units37, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units106, Val(c), Undefined, Argumentsjclcod4f_20(c.s, ctx), Units37)
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_21(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units107 == <<4588, 55407, 15, 12>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units102, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units107, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units102)
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units94, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_23(t.s, ctx)))
Units108 == StringUnits("73.5")
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units95, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units108)))
Statementsjclcod4f_26(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_24(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_25(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 94, 184>>, naming |-> [naming |-> "static", sfi |-> Units97, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_27(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units97, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_27(l1.s, ctx, Str(Units97))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_29(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units93, TRUE, <<>>))
Binaryjclcod4f_30(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units94, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units95, TRUE, <<>>))
Logicaljclcod4f_31(s, ctx) ==
  LET r == Unaryjclcod4f_29(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_30(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 185, 220>>, naming |-> [naming |-> "static", sfi |-> Units98, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units98, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_32(l1.s, ctx, Str(Units98))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_15(i.s, i.ctx)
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
  IN FaultActionOf(s, <<99, 108, 111, 99, 107, 119, 105, 115, 101>>, converted, {})
clockwise == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 111, 117, 110, 116, 101, 114, 99, 108, 111, 99, 107, 119, 105, 115, 101>>, converted, {})
counterclockwise == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 111, 116, 97, 116, 105, 111, 110, 80, 114, 101, 115, 101, 114, 118, 101, 100>>, converted.args)
rotationPreserved == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ clockwise
        \/ counterclockwise
Spec == /\ Init
        /\ [][Next]_vars
====
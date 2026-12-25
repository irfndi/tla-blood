---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 37
Units21 == <<1>>
Units44 == StringUnits("delay")
Units58 == StringUnits("String")
Units66 == StringUnits("d")
Units81 == StringUnits("next")
Units124 == StringUnits("tap")
Units135 == StringUnits("tested")
Units136 == StringUnits("result")
Units137 == StringUnits("expected")
Units138 == StringUnits("wrapped")
Units139 == StringUnits("beforeWrap")
Units140 == StringUnits("previousSample")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units135, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units136, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units137, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units135, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units141 == <<4588, 55407, 9, 13>>
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units44, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units141, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>), Units44)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units66, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_6(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_8(s, ctx) ==
  LET r == LocalValue(s, 1, Units66) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units81), TRUE, Empty))
Units142 == <<4588, 55407, 10, 5>>
Units143 == StringUnits("d.next")
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units142, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units21, e |-> -2])>>), Units143)
Units144 == <<4588, 55407, 11, 5>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units144, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units21, e |-> -1])>>), Units143)
Units145 == <<4588, 55407, 12, 5>>
Units146 == <<3>>
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units145, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units146, e |-> -2])>>), Units143)
Units147 == <<4588, 55407, 13, 5>>
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units147, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units143)
Unaryjclcod4f_16(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_17(s, ctx) ==
  LET a1 == Unaryjclcod4f_16(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_18(s, ctx) ==
  LET r == LocalValue(s, 1, Units66) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units124), TRUE, Empty))
Units148 == <<4588, 55407, 14, 21>>
Units149 == StringUnits("d.tap")
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units148, Val(c).f, Val(c).this, Argumentsjclcod4f_17(c.s, ctx), Units149)
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_19(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units150 == <<4588, 55407, 14, 12>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units58, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units150, Val(c), Undefined, Argumentsjclcod4f_20(c.s, ctx), Units58)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units136, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_21(t.s, ctx)))
Units151 == StringUnits("0.75")
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units137, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units151)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_9(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_11(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_13(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(GetValueThen(Calljclcod4f_15(q5.s, ctx)), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  LET q7 == StatementResult(Assignjclcod4f_22(q6.s, ctx), Val(q6)) IN IF IsAbrupt(q7) THEN q7 ELSE
  StatementResult(Assignjclcod4f_23(q7.s, ctx), Val(q7))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_24(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 159>>, naming |-> [naming |-> "static", sfi |-> Units138, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units138, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units138))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units152 == <<4588, 55407, 20, 13>>
Calljclcod4f_28(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units44, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units152, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>), Units44)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units66, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_28(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units153 == <<4588, 55407, 21, 5>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units153, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units21, e |-> -1])>>), Units143)
Units154 == <<4588, 55407, 22, 5>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units154, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units146, e |-> -2])>>), Units143)
Units155 == <<4588, 55407, 23, 5>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units155, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units143)
Units156 == <<4588, 55407, 24, 21>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units156, Val(c).f, Val(c).this, Argumentsjclcod4f_17(c.s, ctx), Units149)
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units157 == <<4588, 55407, 24, 12>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units58, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units157, Val(c), Undefined, Argumentsjclcod4f_40(c.s, ctx), Units58)
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units136, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_41(t.s, ctx)))
Statementsjclcod4f_44(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_29(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_31(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(GetValueThen(Calljclcod4f_33(q3.s, ctx)), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_35(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_42(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_23(q6.s, ctx), Val(q6))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_44(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 160, 302>>, naming |-> [naming |-> "static", sfi |-> Units139, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units139, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units139))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_47(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units135, TRUE, <<>>))
Binaryjclcod4f_48(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units136, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units137, TRUE, <<>>))
Logicaljclcod4f_49(s, ctx) ==
  LET r == Unaryjclcod4f_47(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_48(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 303, 338>>, naming |-> [naming |-> "static", sfi |-> Units140, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units140, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units140))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_49(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<119, 114, 97, 112, 112, 101, 100>>, converted, {})
wrapped == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<98, 101, 102, 111, 114, 101, 87, 114, 97, 112>>, converted, {})
beforeWrap == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<112, 114, 101, 118, 105, 111, 117, 115, 83, 97, 109, 112, 108, 101>>, converted.args)
previousSample == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ wrapped
        \/ beforeWrap
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 66
Units29 == StringUnits("undefined")
Units46 == StringUnits("Array")
Units181 == StringUnits("heap")
Units196 == StringUnits("push")
Units198 == StringUnits("heap.push")
Units238 == StringUnits("result")
Units293 == StringUnits("clear")
Units321 == StringUnits("peek")
Units405 == StringUnits("FixedReverseHeap")
Units459 == StringUnits("tested")
Units460 == StringUnits("expected")
Units461 == StringUnits("clearedHeat")
Units462 == StringUnits("freshHeat")
Units463 == StringUnits("emptyHasNoTime")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units459, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units238, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units460, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_5(s, ctx) ==
  LET a1 == IdentifierValue(s, ctx.lex, Units46, TRUE, <<>>) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>)
Units464 == <<4588, 55407, 8, 16>>
Newjclcod4f_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units405, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units464, Val(r), Argumentsjclcod4f_5(r.s, ctx), Units405)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units181, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_6(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_8(s, ctx) ==
  LET r == LocalValue(s, 1, Units181) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units196), TRUE, Empty))
Units465 == <<4588, 55407, 9, 8>>
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units465, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 34, m |-> <<>>, e |-> 0])>>), Units198)
Memberjclcod4f_10(s, ctx) ==
  LET r == LocalValue(s, 1, Units181) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units293), TRUE, Empty))
Units466 == <<4588, 55407, 10, 8>>
Units467 == StringUnits("heap.clear")
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units466, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units467)
Assignjclcod4f_12(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units459, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Memberjclcod4f_13(s, ctx) ==
  LET r == LocalValue(s, 1, Units181) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units321), TRUE, Empty))
Units468 == <<4588, 55407, 12, 24>>
Units469 == StringUnits("heap.peek")
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units468, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units469)
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_14(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units470 == StringUnits("String")
Units471 == <<4588, 55407, 12, 12>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units470, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units471, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units470)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units238, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_16(t.s, ctx)))
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units460, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units29)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_7(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(GetValueThen(Calljclcod4f_9(q1.s, ctx)), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_11(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_12(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_17(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_18(q5.s, ctx), Val(q5))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_19(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 164>>, naming |-> [naming |-> "static", sfi |-> Units461, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units461, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units461))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units472 == <<4588, 55407, 17, 16>>
Newjclcod4f_23(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units405, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units472, Val(r), Argumentsjclcod4f_5(r.s, ctx), Units405)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units181, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_23(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units473 == <<4588, 55407, 19, 24>>
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units473, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units469)
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units474 == <<4588, 55407, 19, 12>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units470, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units474, Val(c), Undefined, Argumentsjclcod4f_28(c.s, ctx), Units470)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units238, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Statementsjclcod4f_32(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_24(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_12(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_30(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_18(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_32(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 165, 295>>, naming |-> [naming |-> "static", sfi |-> Units462, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_33(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_34(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units462, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_33(l1.s, ctx, Str(Units462))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_35(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units459, TRUE, <<>>))
Binaryjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units238, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units460, TRUE, <<>>))
Logicaljclcod4f_37(s, ctx) ==
  LET r == Unaryjclcod4f_35(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_36(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 296, 331>>, naming |-> [naming |-> "static", sfi |-> Units463, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units463, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units463))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_37(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 108, 101, 97, 114, 101, 100, 72, 101, 97, 116>>, converted, {})
clearedHeat == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 114, 101, 115, 104, 72, 101, 97, 116>>, converted, {})
freshHeat == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<101, 109, 112, 116, 121, 72, 97, 115, 78, 111, 84, 105, 109, 101>>, converted.args)
emptyHasNoTime == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ clearedHeat
        \/ freshHeat
Spec == /\ Init
        /\ [][Next]_vars
====
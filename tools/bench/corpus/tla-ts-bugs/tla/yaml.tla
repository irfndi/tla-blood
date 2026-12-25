---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 35
Units95 == StringUnits("text")
Units96 == StringUnits("indent")
Units164 == StringUnits("implicitKey")
Units236 == StringUnits("type")
Units325 == StringUnits("PLAIN")
Units398 == StringUnits("source")
Units402 == StringUnits("scalar")
Units404 == StringUnits("double-quoted-scalar")
Units419 == StringUnits("createScalarToken")
Units493 == StringUnits("tested")
Units494 == StringUnits("style")
Units495 == StringUnits("hasByteOrderMark")
Units496 == StringUnits("matchesSource")
Units497 == StringUnits("save")
Units498 == StringUnits("keepsText")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units493, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units494, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units495, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units496, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units499 == StringUnits("hasMark")
Units500 == <<65279, 110, 97, 109, 101>>
Units501 == StringUnits("name")
Conditionaljclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units499) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units500)) ELSE Ok(r.s, Str(Units501))
Declarejclcod4f_7(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units95, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_6(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units502 == StringUnits("isKey")
Objectjclcod4f_8(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units164), LocalValue(o.s, 2, Units502)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units96), Ok(p1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units236), Ok(p2.s, Str(Units325))) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units95) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_8(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units503 == <<4588, 55407, 10, 17>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units419, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units503, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units419)
Units504 == StringUnits("token")
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units504, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_10(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_12(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units493, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units504) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units236), pos)
Units505 == <<4588, 55407, 12, 17>>
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units494, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), MemberValuejclcod4f_13(t.s, ctx, Units505))
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units495, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units499))
MemberValuejclcod4f_16(s, ctx, pos) ==
  LET r == LocalValue(s, 4, Units504) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units398), pos)
Units506 == <<34, 65279, 110, 97, 109, 101, 34>>
Conditionaljclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 1, Units499) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units506)) ELSE Ok(r.s, Str(Units501))
Units507 == <<4588, 55407, 14, 25>>
Binaryjclcod4f_18(s, ctx) ==
  LET r == MemberValuejclcod4f_16(s, ctx, Units507) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Conditionaljclcod4f_17(r.s, ctx))
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units496, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Binaryjclcod4f_18(t.s, ctx))
Statementsjclcod4f_20(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_7(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_12(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_14(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_15(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_19(q5.s, ctx), Val(q5))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_20(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 321>>, naming |-> [naming |-> "static", sfi |-> Units497, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units497, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_21(l1.s, ctx, Str(Units497))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_23(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units493, TRUE, <<>>))
Conditionaljclcod4f_24(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units495, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Str(Units404)) ELSE Ok(r.s, Str(Units402))
Binaryjclcod4f_25(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units494, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Conditionaljclcod4f_24(r.s, ctx))
Logicaljclcod4f_26(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units496, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_25(r.s, ctx)
Logicaljclcod4f_27(s, ctx) ==
  LET r == Unaryjclcod4f_23(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_26(r.s, ctx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 322, 423>>, naming |-> [naming |-> "static", sfi |-> Units498, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_28(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_29(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units498, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_28(l1.s, ctx, Str(Units498))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_27(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
            e2 == Convert1(e1.s, a[3])
        IN [s |-> e2.s, args |-> <<e1.v, e2.v>>]
  IN FaultActionOf(s, <<115, 97, 118, 101>>, converted, {}, a, "save throws: ", ", at model.ts:8")
save(hasMark, isKey) == heap' \in ApplyTo(Step2, <<heap, hasMark, isKey>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 84, 101, 120, 116>>, converted.args)
keepsText == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \E hasMark \in BOOLEAN, isKey \in BOOLEAN : save(hasMark, isKey)
Spec == /\ Init
        /\ [][Next]_vars
====
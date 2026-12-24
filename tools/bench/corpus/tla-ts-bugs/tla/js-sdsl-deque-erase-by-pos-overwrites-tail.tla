---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 207
Units43 == StringUnits("Deque")
Units154 == StringUnits("eraseElementByPos")
Units493 == StringUnits("0")
Units1144 == StringUnits("1")
Units1233 == StringUnits("tested")
Units1234 == StringUnits("items")
Units1235 == StringUnits("afterLast")
Units1236 == StringUnits("didEraseLast")
Units1237 == StringUnits("eraseMiddle")
Units1238 == StringUnits("eraseLast")
Units1239 == StringUnits("erasesOnlyThatPosition")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1233, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1234, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1235, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1236, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_6(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1233, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units493), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units1144), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 20, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(<<50>>), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(<<51>>), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 40, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == Arrayjclcod4f_7(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1240 == <<4588, 55407, 10, 17>>
Newjclcod4f_9(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units43, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1240, Val(r), Argumentsjclcod4f_8(r.s, ctx), Units43)
Units1241 == StringUnits("deque")
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1241, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_9(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_11(s, ctx) ==
  LET r == LocalValue(s, 1, Units1241) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units154), TRUE, Empty))
Units1242 == <<4588, 55407, 11, 9>>
Units1243 == StringUnits("deque.eraseElementByPos")
Calljclcod4f_12(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1242, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units1243)
Arrayjclcod4f_13(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == LocalValue(a.s, 1, Units1241) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIteratorNamed(e1.s, Val(e1), Units1241) IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  Ok(e1p.s, Val(e1p)))
Units1244 == StringUnits("join")
Memberjclcod4f_14(s, ctx) ==
  LET r == Arrayjclcod4f_13(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1244), TRUE, Empty))
Units1245 == <<4588, 55407, 12, 22>>
Units1246 == StringUnits(",")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1245, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1246)>>))
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1234, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_15(t.s, ctx)))
Statementsjclcod4f_17(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_6(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_10(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_12(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_16(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_17(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 133>>, naming |-> [naming |-> "static", sfi |-> Units1237, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_18(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1237, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_18(l1.s, ctx, Str(Units1237))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1236, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1247 == <<4588, 55407, 17, 17>>
Newjclcod4f_23(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units43, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units1247, Val(r), Argumentsjclcod4f_8(r.s, ctx), Units43)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1241, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_23(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1248 == <<4588, 55407, 18, 9>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_11(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1248, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>), Units1243)
Units1249 == <<4588, 55407, 19, 26>>
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1249, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1246)>>))
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1235, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_29(t.s, ctx)))
Statementsjclcod4f_31(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_20(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_24(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_26(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_30(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_31(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 134, 276>>, naming |-> [naming |-> "static", sfi |-> Units1238, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_32(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1238, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_32(l1.s, ctx, Str(Units1238))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_34(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1233, TRUE, <<>>))
Units1250 == StringUnits("10,30,40")
Binaryjclcod4f_35(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1234, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units1250)))
Logicaljclcod4f_36(s, ctx) ==
  LET r == Unaryjclcod4f_34(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_35(r.s, ctx)
Unaryjclcod4f_37(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1236, TRUE, <<>>))
Units1251 == StringUnits("10,20,30")
Binaryjclcod4f_38(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1235, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units1251)))
Logicaljclcod4f_39(s, ctx) ==
  LET r == Unaryjclcod4f_37(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_38(r.s, ctx)
Logicaljclcod4f_40(s, ctx) ==
  LET r == Logicaljclcod4f_36(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_39(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 277, 364>>, naming |-> [naming |-> "static", sfi |-> Units1239, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1239, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units1239))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_40(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 114, 97, 115, 101, 77, 105, 100, 100, 108, 101>>, converted, {}, a, "eraseMiddle throws: ", ", at model.ts:8")
eraseMiddle == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<101, 114, 97, 115, 101, 76, 97, 115, 116>>, converted, {}, a, "eraseLast throws: ", ", at model.ts:15")
eraseLast == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<101, 114, 97, 115, 101, 115, 79, 110, 108, 121, 84, 104, 97, 116, 80, 111, 115, 105, 116, 105, 111, 110>>, converted.args)
erasesOnlyThatPosition == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ eraseMiddle
        \/ eraseLast
Spec == /\ Init
        /\ [][Next]_vars
====
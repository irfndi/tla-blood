---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 220
Units135 == StringUnits("\n")
Units143 == StringUnits("split")
Units227 == StringUnits("canvas")
Units244 == StringUnits("formatCanvas")
Units279 == StringUnits("textBox")
Arraynve86xys_945(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units41), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units43), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arraynve86xys_3374(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units41), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units43), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units1108 == StringUnits("padding")
Units1279 == StringUnits("result")
Units1281 == StringUnits("tested")
Units1282 == StringUnits("expected")
Units1283 == StringUnits("paddedBox")
Units1284 == StringUnits("plainBox")
Units1285 == StringUnits("bottomFrameIntact")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1281, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1279, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1282, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1281, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1286 == <<4588, 55407, 9, 15>>
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units227, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1286, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0])>>), Units227)
Units1287 == StringUnits("box")
Declarejclcod4f_7(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1287, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_6(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_9(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1108), Arraynve86xys_945(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Units1288 == StringUnits("One\nTwo\nTri")
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units1287) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a7 == Objectjclcod4f_9(a1.s, ctx) IN IF IsAbrupt(a7) THEN a7 ELSE
  Ok(a7.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Str(Units1288), Val(a7)>>)
Units1289 == <<4588, 55407, 10, 3>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units279, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1289, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units279)
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units1287) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1290 == <<4588, 55407, 11, 12>>
Calljclcod4f_13(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1290, Val(c), Undefined, Argumentsjclcod4f_12(c.s, ctx), Units244)
Memberjclcod4f_14(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units143), TRUE, Empty))
Units1291 == <<4588, 55407, 11, 30>>
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1291, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units135)>>))
Memberjclcod4f_16(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0])))
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1279, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Memberjclcod4f_16(t.s, ctx)))
Units1292 == StringUnits("+----+")
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1282, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1292)))
Statementsjclcod4f_19(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_11(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_17(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_18(q4.s, ctx), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_19(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 188>>, naming |-> [naming |-> "static", sfi |-> Units1283, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_20(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_21(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1283, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_20(l1.s, ctx, Str(Units1283))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1293 == <<4588, 55407, 17, 15>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units227, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1293, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0])>>), Units227)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units1287, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_23(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_26(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units1108), Arraynve86xys_3374(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units1287) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a7 == Objectjclcod4f_26(a1.s, ctx) IN IF IsAbrupt(a7) THEN a7 ELSE
  Ok(a7.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Str(Units1288), Val(a7)>>)
Units1294 == <<4588, 55407, 18, 3>>
Calljclcod4f_28(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units279, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1294, Val(c), Undefined, Argumentsjclcod4f_27(c.s, ctx), Units279)
Units1295 == <<4588, 55407, 19, 12>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units244, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1295, Val(c), Undefined, Argumentsjclcod4f_12(c.s, ctx), Units244)
Memberjclcod4f_31(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_30(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units143), TRUE, Empty))
Units1296 == <<4588, 55407, 19, 30>>
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1296, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units135)>>))
Memberjclcod4f_33(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_32(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0])))
Assignjclcod4f_34(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1279, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Memberjclcod4f_33(t.s, ctx)))
Statementsjclcod4f_36(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_24(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_28(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_34(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_18(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_36(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 189, 376>>, naming |-> [naming |-> "static", sfi |-> Units1284, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_37(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_38(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1284, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_37(l1.s, ctx, Str(Units1284))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_39(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1281, TRUE, <<>>))
Binaryjclcod4f_40(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1279, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1282, TRUE, <<>>))
Logicaljclcod4f_41(s, ctx) ==
  LET r == Unaryjclcod4f_39(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_40(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 377, 412>>, naming |-> [naming |-> "static", sfi |-> Units1285, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1285, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units1285))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_41(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 97, 100, 100, 101, 100, 66, 111, 120>>, converted, {})
paddedBox == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 108, 97, 105, 110, 66, 111, 120>>, converted, {})
plainBox == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<98, 111, 116, 116, 111, 109, 70, 114, 97, 109, 101, 73, 110, 116, 97, 99, 116>>, converted.args)
bottomFrameIntact == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ paddedBox
        \/ plainBox
Spec == /\ Init
        /\ [][Next]_vars
====
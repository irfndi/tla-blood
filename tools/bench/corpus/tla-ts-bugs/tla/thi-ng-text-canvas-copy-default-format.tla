---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 220
Units227 == StringUnits("canvas")
Units236 == StringUnits("setFormat")
Units238 == StringUnits("getAt")
Units272 == StringUnits("clear")
Units295 == StringUnits("c")
Units341 == StringUnits(".")
Units364 == StringUnits("String")
Units644 == StringUnits("5")
Units731 == StringUnits("copy")
Units1299 == StringUnits("result")
Units1301 == StringUnits("tested")
Units1302 == StringUnits("expected")
Units1303 == StringUnits("resetCopy")
Units1304 == StringUnits("resetOriginal")
Units1305 == StringUnits("resetRestoresBlue")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1301, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1299, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1302, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1301, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units1306 == <<4588, 55407, 9, 13>>
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units227, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1306, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0])>>), Units227)
Declarejclcod4f_7(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units295, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_6(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units295) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])>>)
Units1307 == <<4588, 55407, 10, 3>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units236, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1307, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units236)
Memberjclcod4f_10(s, ctx) ==
  LET r == LocalValue(s, 1, Units295) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units731), TRUE, Empty))
Units1308 == <<4588, 55407, 11, 19>>
Units1309 == StringUnits("c.copy")
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1308, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units1309)
Units1310 == StringUnits("frame")
Declarejclcod4f_12(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units1310, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_11(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units1310) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), True, Str(Units341)>>)
Units1311 == <<4588, 55407, 12, 3>>
Calljclcod4f_14(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units272, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1311, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units272)
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units1310) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Units1312 == <<4588, 55407, 13, 19>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units238, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1312, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units238)
Binaryjclcod4f_17(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), ">>>", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 16, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == Binaryjclcod4f_17(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1313 == <<4588, 55407, 13, 12>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units364, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1313, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units364)
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1299, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_19(t.s, ctx)))
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1302, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units644)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_7(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_9(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_12(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_14(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_20(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_21(q6.s, ctx), Val(q6))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_22(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 191>>, naming |-> [naming |-> "static", sfi |-> Units1303, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1303, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_23(l1.s, ctx, Str(Units1303))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1314 == <<4588, 55407, 19, 13>>
Calljclcod4f_26(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units227, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1314, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0])>>), Units227)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units295, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_26(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1315 == <<4588, 55407, 20, 3>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units236, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1315, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units236)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units1310, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), LocalValue(l1.s, 1, Units295)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units1316 == <<4588, 55407, 22, 3>>
Calljclcod4f_32(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units272, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1316, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units272)
Units1317 == <<4588, 55407, 23, 19>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units238, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1317, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units238)
Binaryjclcod4f_35(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_34(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), ">>>", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 16, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == Binaryjclcod4f_35(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units1318 == <<4588, 55407, 23, 12>>
Calljclcod4f_37(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units364, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1318, Val(c), Undefined, Argumentsjclcod4f_36(c.s, ctx), Units364)
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1299, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_37(t.s, ctx)))
Statementsjclcod4f_40(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_27(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(GetValueThen(Calljclcod4f_29(q2.s, ctx)), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_30(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(GetValueThen(Calljclcod4f_32(q4.s, ctx)), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  LET q6 == StatementResult(Assignjclcod4f_38(q5.s, ctx), Val(q5)) IN IF IsAbrupt(q6) THEN q6 ELSE
  StatementResult(Assignjclcod4f_21(q6.s, ctx), Val(q6))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_40(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 192, 375>>, naming |-> [naming |-> "static", sfi |-> Units1304, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1304, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units1304))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_43(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1301, TRUE, <<>>))
Binaryjclcod4f_44(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1299, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1302, TRUE, <<>>))
Logicaljclcod4f_45(s, ctx) ==
  LET r == Unaryjclcod4f_43(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_44(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 376, 411>>, naming |-> [naming |-> "static", sfi |-> Units1305, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_46(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_47(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1305, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_46(l1.s, ctx, Str(Units1305))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_45(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 115, 101, 116, 67, 111, 112, 121>>, converted, {})
resetCopy == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<114, 101, 115, 101, 116, 79, 114, 105, 103, 105, 110, 97, 108>>, converted, {})
resetOriginal == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 115, 101, 116, 82, 101, 115, 116, 111, 114, 101, 115, 66, 108, 117, 101>>, converted.args)
resetRestoresBlue == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ resetCopy
        \/ resetOriginal
Spec == /\ Init
        /\ [][Next]_vars
====
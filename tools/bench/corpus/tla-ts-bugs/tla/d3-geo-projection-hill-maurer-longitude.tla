---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 732
Units60 == StringUnits("point")
Units124 == StringUnits("0")
Units125 == StringUnits("1")
Units155 == StringUnits("p")
Units316 == StringUnits("invert")
Membernve86xys_1019(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units19, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units326), TRUE, Empty))
Units328 == StringUnits("Math.round")
Argumentsnve86xys_1260(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units60) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units447 == StringUnits("result")
Units912 == StringUnits("scale")
Units1824 == StringUnits("ratio")
Units2065 == StringUnits("location")
Units4510 == StringUnits("geoHill")
Units4611 == StringUnits("tested")
Units4612 == StringUnits("expected")
Units4613 == StringUnits("maurer")
Units4614 == StringUnits("defaultHill")
Units4615 == StringUnits("keepsLongitude")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4611, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units447, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4612, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4611, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units4616 == <<4588, 55407, 9, 13>>
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4510, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4616, Val(c), Undefined, Ok(c.s, <<>>), Units4510)
Memberjclcod4f_7(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1824), TRUE, Empty))
Units4617 == <<4588, 55407, 9, 23>>
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4617, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>))
Memberjclcod4f_9(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units912), TRUE, Empty))
Units4618 == <<4588, 55407, 9, 32>>
Calljclcod4f_10(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4618, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0])>>))
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units155, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_10(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_12(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units124), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 150, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units125), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 60, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == Arrayjclcod4f_12(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4619 == <<4588, 55407, 10, 17>>
Calljclcod4f_14(s, ctx) ==
  LET c == LocalValue(s, 1, Units155) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4619, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units155)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units60, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_14(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_17(s, ctx) ==
  LET r == LocalValue(s, 1, Units155) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units316), TRUE, Empty))
Units4620 == <<4588, 55407, 11, 22>>
Units4621 == StringUnits("p.invert")
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4620, Val(c).f, Val(c).this, Argumentsnve86xys_1260(c.s, ctx), Units4621)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units2065, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_18(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_20(s, ctx) ==
  LET r == LocalValue(s, 3, Units2065) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Binaryjclcod4f_21(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_20(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1000, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == Binaryjclcod4f_21(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4622 == <<4588, 55407, 12, 24>>
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1019(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4622, Val(c).f, Val(c).this, Argumentsjclcod4f_22(c.s, ctx), Units328)
Binaryjclcod4f_25(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_24(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1000, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == Binaryjclcod4f_25(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4623 == StringUnits("String")
Units4624 == <<4588, 55407, 12, 12>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4623, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4624, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units4623)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units447, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4612, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<49, 53, 48>>)))
Statementsjclcod4f_30(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_15(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_19(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_28(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_29(q5.s, ctx), Val(q5))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_30(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 213>>, naming |-> [naming |-> "static", sfi |-> Units4613, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4613, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_31(l1.s, ctx, Str(Units4613))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units4625 == <<4588, 55407, 18, 13>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4510, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4625, Val(c), Undefined, Ok(c.s, <<>>), Units4510)
Memberjclcod4f_35(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_34(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units912), TRUE, Empty))
Units4626 == <<4588, 55407, 18, 23>>
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4626, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 100, m |-> <<>>, e |-> 0])>>))
Declarejclcod4f_37(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units155, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_36(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units4627 == <<4588, 55407, 19, 17>>
Calljclcod4f_40(s, ctx) ==
  LET c == LocalValue(s, 1, Units155) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4627, Val(c), Undefined, Argumentsjclcod4f_13(c.s, ctx), Units155)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units60, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_40(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units4628 == <<4588, 55407, 20, 22>>
Calljclcod4f_44(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4628, Val(c).f, Val(c).this, Argumentsnve86xys_1260(c.s, ctx), Units4621)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units2065, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_44(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units4629 == <<4588, 55407, 21, 24>>
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1019(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4629, Val(c).f, Val(c).this, Argumentsjclcod4f_22(c.s, ctx), Units328)
Binaryjclcod4f_51(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_50(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1000, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_52(s, ctx) ==
  LET a1 == Binaryjclcod4f_51(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4630 == <<4588, 55407, 21, 12>>
Calljclcod4f_53(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4623, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4630, Val(c), Undefined, Argumentsjclcod4f_52(c.s, ctx), Units4623)
Assignjclcod4f_54(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units447, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_53(t.s, ctx)))
Statementsjclcod4f_56(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_41(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Declarejclcod4f_45(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_54(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_29(q5.s, ctx), Val(q5))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_56(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 214, 417>>, naming |-> [naming |-> "static", sfi |-> Units4614, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_57(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_58(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4614, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_57(l1.s, ctx, Str(Units4614))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_59(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units4611, TRUE, <<>>))
Binaryjclcod4f_60(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units447, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4612, TRUE, <<>>))
Logicaljclcod4f_61(s, ctx) ==
  LET r == Unaryjclcod4f_59(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_60(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 418, 453>>, naming |-> [naming |-> "static", sfi |-> Units4615, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4615, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units4615))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_61(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 97, 117, 114, 101, 114>>, converted, {})
maurer == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 101, 102, 97, 117, 108, 116, 72, 105, 108, 108>>, converted, {})
defaultHill == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 76, 111, 110, 103, 105, 116, 117, 100, 101>>, converted.args)
keepsLongitude == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ maurer
        \/ defaultHill
Spec == /\ Init
        /\ [][Next]_vars
====
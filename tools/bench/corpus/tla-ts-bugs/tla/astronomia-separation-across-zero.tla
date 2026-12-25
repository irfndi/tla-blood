---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 67
Units16 == StringUnits("Math")
MemberValuer7bukabz_79(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units16, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(<<80, 73>>), pos)
Units99 == StringUnits("round")
Units113 == StringUnits("Coord")
Units420 == StringUnits("sep")
Units544 == StringUnits("tested")
Units545 == StringUnits("result")
Units546 == StringUnits("expected")
Units547 == StringUnits("acrossZero")
Units548 == StringUnits("awayFromZero")
Units549 == StringUnits("sixArcminutes")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units544, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units545, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units546, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units544, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units550 == <<13107, 26214, 31948, 179>>
Units551 == <<4588, 55407, 10, 58>>
Binaryjclcod4f_7(s, ctx) ==
  LET r == Ok(s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units550, e |-> -44])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", MemberValuer7bukabz_79(r.s, ctx, Units551))
Binaryjclcod4f_8(s, ctx) ==
  LET r == Binaryjclcod4f_7(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 180, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Binaryjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Units552 == <<4588, 55407, 10, 34>>
Newjclcod4f_10(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units113, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units552, Val(r), Argumentsjclcod4f_9(r.s, ctx), Units113)
Units553 == <<19661, 6553, 13107, 102>>
Units554 == <<4588, 55407, 10, 94>>
Binaryjclcod4f_12(s, ctx) ==
  LET r == Ok(s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units553, e |-> -56])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", MemberValuer7bukabz_79(r.s, ctx, Units554))
Binaryjclcod4f_13(s, ctx) ==
  LET r == Binaryjclcod4f_12(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 180, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == Binaryjclcod4f_13(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Units555 == <<4588, 55407, 10, 72>>
Newjclcod4f_15(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units113, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units555, Val(r), Argumentsjclcod4f_14(r.s, ctx), Units113)
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == Newjclcod4f_10(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Newjclcod4f_15(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units556 == <<4588, 55407, 10, 30>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units420, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units556, Val(c), Undefined, Argumentsjclcod4f_16(c.s, ctx), Units420)
Binaryjclcod4f_18(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_17(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 10800, m |-> <<>>, e |-> 0])))
Units557 == <<4588, 55407, 10, 123>>
Binaryjclcod4f_20(s, ctx) ==
  LET r == Binaryjclcod4f_18(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", MemberValuer7bukabz_79(r.s, ctx, Units557))
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == Binaryjclcod4f_20(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_22(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units16, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units99), TRUE, Empty))
Units558 == <<4588, 55407, 10, 24>>
Units559 == StringUnits("Math.round")
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units558, Val(c).f, Val(c).this, Argumentsjclcod4f_21(c.s, ctx), Units559)
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_23(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units560 == StringUnits("String")
Units561 == <<4588, 55407, 10, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units560, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units561, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units560)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units545, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Assignjclcod4f_27(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units546, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<54>>)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_26(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_27(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 172>>, naming |-> [naming |-> "static", sfi |-> Units547, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units547, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units547))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units562 == <<13107, 26214, 19660, 79>>
Units563 == <<4588, 55407, 16, 56>>
Binaryjclcod4f_33(s, ctx) ==
  LET r == Ok(s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units562, e |-> -48])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", MemberValuer7bukabz_79(r.s, ctx, Units563))
Binaryjclcod4f_34(s, ctx) ==
  LET r == Binaryjclcod4f_33(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 180, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_35(s, ctx) ==
  LET a1 == Binaryjclcod4f_34(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Units564 == <<4588, 55407, 16, 34>>
Newjclcod4f_36(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units113, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units564, Val(r), Argumentsjclcod4f_35(r.s, ctx), Units113)
Units565 == <<19661, 6553, 13107, 80>>
Units566 == <<4588, 55407, 16, 93>>
Binaryjclcod4f_38(s, ctx) ==
  LET r == Ok(s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units565, e |-> -48])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", MemberValuer7bukabz_79(r.s, ctx, Units566))
Binaryjclcod4f_39(s, ctx) ==
  LET r == Binaryjclcod4f_38(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 180, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == Binaryjclcod4f_39(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Units567 == <<4588, 55407, 16, 70>>
Newjclcod4f_41(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units113, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units567, Val(r), Argumentsjclcod4f_40(r.s, ctx), Units113)
Argumentsjclcod4f_42(s, ctx) ==
  LET a1 == Newjclcod4f_36(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Newjclcod4f_41(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units568 == <<4588, 55407, 16, 30>>
Calljclcod4f_43(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units420, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units568, Val(c), Undefined, Argumentsjclcod4f_42(c.s, ctx), Units420)
Binaryjclcod4f_44(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_43(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 10800, m |-> <<>>, e |-> 0])))
Units569 == <<4588, 55407, 16, 122>>
Binaryjclcod4f_46(s, ctx) ==
  LET r == Binaryjclcod4f_44(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", MemberValuer7bukabz_79(r.s, ctx, Units569))
Argumentsjclcod4f_47(s, ctx) ==
  LET a1 == Binaryjclcod4f_46(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units570 == <<4588, 55407, 16, 24>>
Calljclcod4f_49(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units570, Val(c).f, Val(c).this, Argumentsjclcod4f_47(c.s, ctx), Units559)
Argumentsjclcod4f_50(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_49(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units571 == <<4588, 55407, 16, 12>>
Calljclcod4f_51(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units560, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units571, Val(c), Undefined, Argumentsjclcod4f_50(c.s, ctx), Units560)
Assignjclcod4f_52(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units545, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_51(t.s, ctx)))
Statementsjclcod4f_54(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_52(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_27(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 173, 343>>, naming |-> [naming |-> "static", sfi |-> Units548, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_55(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_56(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units548, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_55(l1.s, ctx, Str(Units548))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_57(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units544, TRUE, <<>>))
Binaryjclcod4f_58(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units545, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units546, TRUE, <<>>))
Logicaljclcod4f_59(s, ctx) ==
  LET r == Unaryjclcod4f_57(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_58(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 344, 379>>, naming |-> [naming |-> "static", sfi |-> Units549, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_60(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_61(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units549, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_60(l1.s, ctx, Str(Units549))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_28(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_54(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_59(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 99, 114, 111, 115, 115, 90, 101, 114, 111>>, converted, {})
acrossZero == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 119, 97, 121, 70, 114, 111, 109, 90, 101, 114, 111>>, converted, {})
awayFromZero == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 105, 120, 65, 114, 99, 109, 105, 110, 117, 116, 101, 115>>, converted.args)
sixArcminutes == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ acrossZero
        \/ awayFromZero
Spec == /\ Init
        /\ [][Next]_vars
====
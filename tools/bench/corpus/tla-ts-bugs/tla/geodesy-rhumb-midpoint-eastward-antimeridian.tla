---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units13 == StringUnits("Math")
Units11 == StringUnits("lon")
Units2 == StringUnits("longitude")
Units9 == StringUnits("rhumbMidpointTo")
Units1 == StringUnits("tested")
Units3 == StringUnits("midpointEastward")
Units4 == StringUnits("midpointWestward")
Units5 == StringUnits("midpointLiesHalfway")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_4(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Unaryjclcod4f_5(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 170, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_6(s, ctx) ==
  LET a2 == Unaryjclcod4f_5(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 20, m |-> <<>>, e |-> 0]), Val(a2)>>)
Units6 == StringUnits("LatLon")
Units7 == <<4588, 55407, 8, 62>>
Newjclcod4f_7(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units7, Val(r), Argumentsjclcod4f_6(r.s, ctx), Units6)
Argumentsjclcod4f_8(s, ctx) ==
  LET a1 == Newjclcod4f_7(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units8 == <<4588, 55407, 8, 26>>
Newjclcod4f_9(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units8, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 170, m |-> <<>>, e |-> 0])>>), Units6)
Memberjclcod4f_10(s, ctx) ==
  LET r == Newjclcod4f_9(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units9), TRUE, Empty))
Units10 == <<4588, 55407, 8, 46>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units10, Val(c).f, Val(c).this, Argumentsjclcod4f_8(c.s, ctx))
MemberValuejclcod4f_12(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units11), pos)
Units12 == <<4588, 55407, 8, 84>>
Argumentsjclcod4f_13(s, ctx) ==
  LET a1 == MemberValuejclcod4f_12(s, ctx, Units12) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units14 == StringUnits("round")
Memberjclcod4f_14(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units13, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units14), TRUE, Empty))
Units15 == <<4588, 55407, 8, 20>>
Units16 == StringUnits("Math.round")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units15, Val(c).f, Val(c).this, Argumentsjclcod4f_13(c.s, ctx), Units16)
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_15(t.s, ctx)))
Statementsjclcod4f_17(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_16(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 115>>, naming |-> [naming |-> "static", sfi |-> Units3, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_18(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_19(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_18(l1.s, ctx, Str(Units3))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units17 == <<4588, 55407, 13, 63>>
Newjclcod4f_21(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units17, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 170, m |-> <<>>, e |-> 0])>>), Units6)
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == Newjclcod4f_21(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units18 == <<4588, 55407, 13, 26>>
Newjclcod4f_25(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units6, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units18, Val(r), Argumentsjclcod4f_6(r.s, ctx), Units6)
Memberjclcod4f_26(s, ctx) ==
  LET r == Newjclcod4f_25(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units9), TRUE, Empty))
Units19 == <<4588, 55407, 13, 47>>
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_26(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units19, Val(c).f, Val(c).this, Argumentsjclcod4f_22(c.s, ctx))
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units11), pos)
Units20 == <<4588, 55407, 13, 84>>
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == MemberValuejclcod4f_28(s, ctx, Units20) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units21 == <<4588, 55407, 13, 20>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units21, Val(c).f, Val(c).this, Argumentsjclcod4f_29(c.s, ctx), Units16)
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_31(t.s, ctx)))
Statementsjclcod4f_33(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_4(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_32(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 116, 230>>, naming |-> [naming |-> "static", sfi |-> Units4, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units4))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_36(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>))
Binaryjclcod4f_37(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 180, m |-> <<>>, e |-> 0])))
Logicaljclcod4f_38(s, ctx) ==
  LET r == Unaryjclcod4f_36(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_37(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 231, 264>>, naming |-> [naming |-> "static", sfi |-> Units5, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units5))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_17(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_33(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_38(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 105, 100, 112, 111, 105, 110, 116, 69, 97, 115, 116, 119, 97, 114, 100>>, converted, {})
midpointEastward == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 105, 100, 112, 111, 105, 110, 116, 87, 101, 115, 116, 119, 97, 114, 100>>, converted, {})
midpointWestward == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 105, 100, 112, 111, 105, 110, 116, 76, 105, 101, 115, 72, 97, 108, 102, 119, 97, 121>>, converted.args)
midpointLiesHalfway == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ midpointEastward
        \/ midpointWestward
Spec == /\ Init
        /\ [][Next]_vars
====
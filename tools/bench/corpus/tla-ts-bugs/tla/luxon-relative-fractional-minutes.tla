---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 573
Units22 == StringUnits("en-US")
Units50 == StringUnits("0")
Units51 == StringUnits("1")
Units108 == StringUnits("base")
Units126 == StringUnits("locale")
Units190 == StringUnits("utc")
Units313 == StringUnits("unit")
Units608 == StringUnits("round")
Units712 == StringUnits("hours")
Units713 == StringUnits("minutes")
Units822 == StringUnits("zone")
Units903 == StringUnits("result")
Membernve86xys_2981(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units189, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1047), TRUE, Empty))
Units1380 == StringUnits("DateTime.fromMillis")
Units3950 == StringUnits("toRelative")
Units3999 == StringUnits("tested")
Units4000 == StringUnits("expected")
Units4001 == StringUnits("chooseUnit")
Units4002 == StringUnits("specifyMinutes")
Units4003 == StringUnits("halfMinutePreserved")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3999, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units903, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4000, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_5(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units822), Ok(o.s, Str(Units190))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units126), Ok(p1.s, Str(Units22))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_6(s, ctx) ==
  LET a2 == Objectjclcod4f_5(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<5245, 18017, 1>>, e |-> 10]), Val(a2)>>)
Units4004 == <<4588, 55407, 8, 25>>
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_2981(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4004, Val(c).f, Val(c).this, Argumentsjclcod4f_6(c.s, ctx), Units1380)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units108, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_8(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_11(s, ctx) ==
  LET a2 == Objectjclcod4f_5(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<9875, 6218, 99>>, e |-> 4]), Val(a2)>>)
Units4005 == <<4588, 55407, 9, 26>>
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_2981(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4005, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx), Units1380)
Units4006 == StringUnits("event")
Declarejclcod4f_14(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units4006, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_13(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3999, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_16(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units50), Ok(a.s, Str(Units712))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units51), Ok(e1.s, Str(Units713))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Objectjclcod4f_17(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units108), LocalValue(o.s, 1, Units108)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units313), Arrayjclcod4f_16(p1.s, ctx)) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units608), Ok(p2.s, False)) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == Objectjclcod4f_17(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_19(s, ctx) ==
  LET r == LocalValue(s, 2, Units4006) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3950), TRUE, Empty))
Units4007 == <<4588, 55407, 11, 18>>
Units4008 == StringUnits("event.toRelative")
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4007, Val(c).f, Val(c).this, Argumentsjclcod4f_18(c.s, ctx), Units4008)
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units903, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_20(t.s, ctx)))
Units4009 == StringUnits("in 0.5 minutes")
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4000, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units4009)))
Statementsjclcod4f_23(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_9(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_14(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_21(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_22(q4.s, ctx), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_23(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 309>>, naming |-> [naming |-> "static", sfi |-> Units4001, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_24(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4001, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_24(l1.s, ctx, Str(Units4001))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units4010 == <<4588, 55407, 16, 25>>
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_2981(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4010, Val(c).f, Val(c).this, Argumentsjclcod4f_6(c.s, ctx), Units1380)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units108, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_29(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units4011 == <<4588, 55407, 17, 26>>
Calljclcod4f_34(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_2981(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4011, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx), Units1380)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units4006, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_34(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Objectjclcod4f_37(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units108), LocalValue(o.s, 1, Units108)) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units313), Ok(p1.s, Str(Units713))) IN IF IsAbrupt(p2) THEN p2 ELSE
  LET p3 == CreateDataThen(Val(o), Str(Units608), Ok(p2.s, False)) IN IF IsAbrupt(p3) THEN p3 ELSE
  Ok(p3.s, Val(o))
Argumentsjclcod4f_38(s, ctx) ==
  LET a1 == Objectjclcod4f_37(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4012 == <<4588, 55407, 19, 18>>
Calljclcod4f_40(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4012, Val(c).f, Val(c).this, Argumentsjclcod4f_38(c.s, ctx), Units4008)
Assignjclcod4f_41(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units903, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_40(t.s, ctx)))
Statementsjclcod4f_43(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_30(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_35(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_41(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_22(q4.s, ctx), Val(q4))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_43(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 310, 607>>, naming |-> [naming |-> "static", sfi |-> Units4002, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4002, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units4002))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_46(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3999, TRUE, <<>>))
Binaryjclcod4f_47(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units903, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4000, TRUE, <<>>))
Logicaljclcod4f_48(s, ctx) ==
  LET r == Unaryjclcod4f_46(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_47(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 608, 643>>, naming |-> [naming |-> "static", sfi |-> Units4003, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_49(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4003, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_49(l1.s, ctx, Str(Units4003))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_48(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 111, 111, 115, 101, 85, 110, 105, 116>>, converted, {})
chooseUnit == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 112, 101, 99, 105, 102, 121, 77, 105, 110, 117, 116, 101, 115>>, converted, {})
specifyMinutes == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<104, 97, 108, 102, 77, 105, 110, 117, 116, 101, 80, 114, 101, 115, 101, 114, 118, 101, 100>>, converted.args)
halfMinutePreserved == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ chooseUnit
        \/ specifyMinutes
Spec == /\ Init
        /\ [][Next]_vars
====
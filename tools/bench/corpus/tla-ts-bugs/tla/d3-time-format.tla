---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 0
Units16 == StringUnits("slice")
Units18 == StringUnits("Date")
Units1 == StringUnits("date")
Units12 == StringUnits("day")
Memberjclcod4f_17(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units18, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(<<85, 84, 67>>), TRUE, Empty))
Units20 == StringUnits("Date.UTC")
Units8 == StringUnits("parse")
Units5 == StringUnits("utcParse")
Units13 == StringUnits("toISOString")
Units2 == StringUnits("expected")
Units3 == StringUnits("read")
Units4 == StringUnits("keepsWeekday")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units6 == <<4588, 55407, 7, 17>>
Units7 == StringUnits("%G-W%V-%u")
Calljclcod4f_4(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units6, Val(c), Undefined, Ok(c.s, <<Str(Units7)>>), Units5)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units8, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_4(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units9 == StringUnits("2024-W09-")
Units10 == StringUnits("weekday")
Binaryjclcod4f_6(s, ctx) ==
  LET r == Ok(s, Str(Units9)) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 1, Units10))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Binaryjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units11 == <<4588, 55407, 8, 15>>
Calljclcod4f_8(s, ctx) ==
  LET c == LocalValue(s, 2, Units8) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units11, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units8)
Declarejclcod4f_9(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units12, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_8(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_10(s, ctx) ==
  LET r == LocalValue(s, 3, Units12) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units13), TRUE, Empty))
Units14 == <<4588, 55407, 9, 14>>
Units15 == StringUnits("day.toISOString")
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units14, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units15)
Memberjclcod4f_12(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units16), TRUE, Empty))
Units17 == <<4588, 55407, 9, 28>>
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units17, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0])>>))
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_13(t.s, ctx)))
Binaryjclcod4f_15(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 25, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", LocalValue(r.s, 1, Units10))
Argumentsjclcod4f_16(s, ctx) ==
  LET a3 == Binaryjclcod4f_15(s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2024, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Val(a3)>>)
Units19 == <<4588, 55407, 10, 28>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units19, Val(c).f, Val(c).this, Argumentsjclcod4f_16(c.s, ctx), Units20)
Argumentsjclcod4f_19(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units21 == <<4588, 55407, 10, 14>>
Newjclcod4f_20(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units18, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units21, Val(r), Argumentsjclcod4f_19(r.s, ctx), Units18)
Memberjclcod4f_21(s, ctx) ==
  LET r == Newjclcod4f_20(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units13), TRUE, Empty))
Units22 == <<4588, 55407, 10, 56>>
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_21(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units22, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Memberjclcod4f_23(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units16), TRUE, Empty))
Units23 == <<4588, 55407, 10, 70>>
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units23, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0])>>))
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_24(t.s, ctx)))
Statementsjclcod4f_26(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_9(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_14(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_25(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_26(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 234>>, naming |-> [naming |-> "static", sfi |-> Units3, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_27(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_27(l1.s, ctx, Str(Units3))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_29(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units2, TRUE, <<>>))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 235, 257>>, naming |-> [naming |-> "static", sfi |-> Units4, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_30(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_30(l1.s, ctx, Str(Units4))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_29(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
        IN [s |-> e1.s, args |-> <<e1.v>>]
  IN FaultActionOf(s, <<114, 101, 97, 100>>, converted, {})
read(weekday) == heap' \in ApplyTo(Step2, <<heap, weekday>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<107, 101, 101, 112, 115, 87, 101, 101, 107, 100, 97, 121>>, converted.args)
keepsWeekday == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \E weekday \in {1, 4, 7} : read(weekday)
Spec == /\ Init
        /\ [][Next]_vars
====
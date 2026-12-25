---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 276
Units78 == StringUnits("0")
Units79 == StringUnits("1")
Units175 == StringUnits("d")
Units187 == StringUnits("2")
Units678 == StringUnits("year")
Units679 == StringUnits("month")
Units776 == StringUnits("day")
Units842 == StringUnits("-")
Units1168 == StringUnits("CalendarChinese")
Units3555 == StringUnits("toGregorian")
Units8396 == StringUnits("fromGregorian")
Units8584 == StringUnits("tested")
Units8585 == StringUnits("result")
Units8586 == StringUnits("expected")
Units8587 == StringUnits("newYearsDay")
Units8588 == StringUnits("newYearsEve")
Units8589 == StringUnits("sameCivilDate")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8584, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8585, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8586, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8584, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units8590 == <<4588, 55407, 9, 13>>
Newjclcod4f_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1168, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units8590, Val(r), Ok(r.s, <<>>), Units1168)
Memberjclcod4f_7(s, ctx) ==
  LET r == Newjclcod4f_6(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units8396), TRUE, Empty))
Units8591 == <<4588, 55407, 9, 35>>
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units8591, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1929, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>))
Memberjclcod4f_9(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3555), TRUE, Empty))
Units8592 == <<4588, 55407, 9, 61>>
Calljclcod4f_10(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_9(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units8592, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Declarejclcod4f_11(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units175, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_10(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_12(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units175) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units678), pos)
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units175) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units679), pos)
MemberValuejclcod4f_14(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units175) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units776), pos)
Units8593 == <<4588, 55407, 10, 15>>
Units8594 == <<4588, 55407, 10, 23>>
Units8595 == <<4588, 55407, 10, 32>>
Arrayjclcod4f_15(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units78), MemberValuejclcod4f_12(a.s, ctx, Units8593)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units79), MemberValuejclcod4f_13(e1.s, ctx, Units8594)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units187), MemberValuejclcod4f_14(e2.s, ctx, Units8595)) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Units8596 == StringUnits("join")
Memberjclcod4f_16(s, ctx) ==
  LET r == Arrayjclcod4f_15(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units8596), TRUE, Empty))
Units8597 == <<4588, 55407, 10, 37>>
Calljclcod4f_17(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_16(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units8597, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units842)>>))
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8585, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_17(t.s, ctx)))
Units8598 == StringUnits("1929-1-1")
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8586, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units8598)))
Statementsjclcod4f_20(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_18(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_19(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_20(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 173>>, naming |-> [naming |-> "static", sfi |-> Units8587, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8587, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_21(l1.s, ctx, Str(Units8587))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units8599 == <<4588, 55407, 16, 13>>
Newjclcod4f_24(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1168, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units8599, Val(r), Ok(r.s, <<>>), Units1168)
Memberjclcod4f_25(s, ctx) ==
  LET r == Newjclcod4f_24(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units8396), TRUE, Empty))
Units8600 == <<4588, 55407, 16, 35>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_25(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units8600, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1928, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 31, m |-> <<>>, e |-> 0])>>))
Memberjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3555), TRUE, Empty))
Units8601 == <<4588, 55407, 16, 63>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units8601, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Declarejclcod4f_29(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units175, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_28(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units8602 == <<4588, 55407, 17, 15>>
Units8603 == <<4588, 55407, 17, 23>>
Units8604 == <<4588, 55407, 17, 32>>
Arrayjclcod4f_33(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units78), MemberValuejclcod4f_12(a.s, ctx, Units8602)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units79), MemberValuejclcod4f_13(e1.s, ctx, Units8603)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units187), MemberValuejclcod4f_14(e2.s, ctx, Units8604)) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Memberjclcod4f_34(s, ctx) ==
  LET r == Arrayjclcod4f_33(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units8596), TRUE, Empty))
Units8605 == <<4588, 55407, 17, 37>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units8605, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units842)>>))
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8585, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Units8606 == StringUnits("1928-12-31")
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units8586, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units8606)))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_29(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_36(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_37(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_38(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 174, 350>>, naming |-> [naming |-> "static", sfi |-> Units8588, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8588, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units8588))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_41(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units8584, TRUE, <<>>))
Binaryjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units8585, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units8586, TRUE, <<>>))
Logicaljclcod4f_43(s, ctx) ==
  LET r == Unaryjclcod4f_41(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_42(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 351, 386>>, naming |-> [naming |-> "static", sfi |-> Units8589, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units8589, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units8589))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_43(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 101, 119, 89, 101, 97, 114, 115, 68, 97, 121>>, converted, {}, a, "newYearsDay throws: ", ", at model.ts:7")
newYearsDay == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 101, 119, 89, 101, 97, 114, 115, 69, 118, 101>>, converted, {}, a, "newYearsEve throws: ", ", at model.ts:14")
newYearsEve == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 97, 109, 101, 67, 105, 118, 105, 108, 68, 97, 116, 101>>, converted.args)
sameCivilDate == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ newYearsDay
        \/ newYearsEve
Spec == /\ Init
        /\ [][Next]_vars
====
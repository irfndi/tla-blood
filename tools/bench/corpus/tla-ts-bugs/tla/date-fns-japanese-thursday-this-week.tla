---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1
Units2 == StringUnits("formatRelative")
Units11 == StringUnits("nextWeek")
Units16 == StringUnits("tested")
Units17 == StringUnits("result")
Units18 == StringUnits("expected")
Units19 == StringUnits("thisThursday")
Units20 == StringUnits("followingThursday")
Units21 == StringUnits("weekLabel")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units16, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units17, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units18, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units16, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units22 == StringUnits("letter")
Units23 == StringUnits("charCodeAt")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, Units22) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units23), TRUE, Empty))
Units24 == <<4588, 55407, 9, 122>>
Units25 == StringUnits("letter.charCodeAt")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units24, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units25)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_7(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 128, 159>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_8(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrowjclcod4f_8(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units26 == StringUnits("Date")
Units27 == <<4588, 55407, 9, 39>>
Units28 == <<30661, 5194, 3>>
Newjclcod4f_10(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units26, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units27, Val(r), Ok(r.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units28, e |-> 9])>>), Units26)
Units29 == <<4588, 55407, 9, 64>>
Newjclcod4f_11(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units26, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units29, Val(r), Ok(r.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<20841, 5184, 3>>, e |-> 9])>>), Units26)
Argumentsjclcod4f_12(s, ctx) ==
  LET a2 == Newjclcod4f_10(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Newjclcod4f_11(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Str(Units11), Val(a2), Val(a3)>>)
Units30 == <<4588, 55407, 9, 12>>
Calljclcod4f_13(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units30, Val(c), Undefined, Argumentsjclcod4f_12(c.s, ctx), Units2)
Units31 == StringUnits("split")
Memberjclcod4f_14(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units31), TRUE, Empty))
Units32 == <<4588, 55407, 9, 89>>
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units32, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>))
Units33 == StringUnits("map")
Memberjclcod4f_16(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units34 == <<4588, 55407, 9, 99>>
Calljclcod4f_17(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_16(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units34, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx))
Units35 == StringUnits("join")
Memberjclcod4f_18(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_17(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units35), TRUE, Empty))
Units36 == <<4588, 55407, 9, 137>>
Units37 == StringUnits(",")
Calljclcod4f_19(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_18(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units36, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units37)>>))
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units17, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_19(t.s, ctx)))
Units38 == StringUnits("20170,36913,12398,101,101,101,101,12398,112")
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units18, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units38)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_20(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_21(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 233>>, naming |-> [naming |-> "static", sfi |-> Units19, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units19, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_23(l1.s, ctx, Str(Units19))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units39 == <<4588, 55407, 15, 122>>
Calljclcod4f_27(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units39, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units25)
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_27(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 361, 392>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_28(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == Arrowjclcod4f_28(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units40 == <<4588, 55407, 15, 39>>
Newjclcod4f_30(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units26, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units40, Val(r), Ok(r.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units28, e |-> 9])>>), Units26)
Units41 == <<4588, 55407, 15, 64>>
Newjclcod4f_31(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units26, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units41, Val(r), Ok(r.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<1201, 5164, 3>>, e |-> 9])>>), Units26)
Argumentsjclcod4f_32(s, ctx) ==
  LET a2 == Newjclcod4f_30(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Newjclcod4f_31(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Str(Units11), Val(a2), Val(a3)>>)
Units42 == <<4588, 55407, 15, 12>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units42, Val(c), Undefined, Argumentsjclcod4f_32(c.s, ctx), Units2)
Memberjclcod4f_34(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_33(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units31), TRUE, Empty))
Units43 == <<4588, 55407, 15, 89>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units43, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>))
Memberjclcod4f_36(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units33), TRUE, Empty))
Units44 == <<4588, 55407, 15, 99>>
Calljclcod4f_37(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_36(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units44, Val(c).f, Val(c).this, Argumentsjclcod4f_29(c.s, ctx))
Memberjclcod4f_38(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_37(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units35), TRUE, Empty))
Units45 == <<4588, 55407, 15, 137>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units45, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units37)>>))
Assignjclcod4f_40(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units17, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_39(t.s, ctx)))
Units46 == StringUnits("32716,36913,12398,101,101,101,101,12398,112")
Assignjclcod4f_41(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units18, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units46)))
Statementsjclcod4f_42(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_40(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_41(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 234, 466>>, naming |-> [naming |-> "static", sfi |-> Units20, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_43(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units20, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_43(l1.s, ctx, Str(Units20))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_45(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units16, TRUE, <<>>))
Binaryjclcod4f_46(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units17, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units18, TRUE, <<>>))
Logicaljclcod4f_47(s, ctx) ==
  LET r == Unaryjclcod4f_45(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_46(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 467, 502>>, naming |-> [naming |-> "static", sfi |-> Units21, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units21, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units21))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_22(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_42(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_47(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 104, 105, 115, 84, 104, 117, 114, 115, 100, 97, 121>>, converted, {})
thisThursday == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<102, 111, 108, 108, 111, 119, 105, 110, 103, 84, 104, 117, 114, 115, 100, 97, 121>>, converted, {})
followingThursday == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<119, 101, 101, 107, 76, 97, 98, 101, 108>>, converted.args)
weekLabel == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ thisThursday
        \/ followingThursday
Spec == /\ Init
        /\ [][Next]_vars
====
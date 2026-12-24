---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 18
Units2 == StringUnits("width")
Units16 == StringUnits("context")
Units20 == StringUnits("standalone")
Units136 == StringUnits("localize")
Units149 == StringUnits("ka")
Units217 == StringUnits("result")
Units281 == StringUnits("wide")
Units329 == StringUnits("afternoon")
Units331 == StringUnits("evening")
Units357 == StringUnits("dayPeriod")
Units391 == StringUnits("tested")
Units392 == StringUnits("expected")
Units393 == StringUnits("showAfternoon")
Units394 == StringUnits("showEvening")
Units395 == StringUnits("labelMatchesPeriod")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units391, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units217, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units392, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units391, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units396 == StringUnits("charCodeAt")
Memberjclcod4f_6(s, ctx) ==
  LET r == LocalValue(s, 1, <<99>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units396), TRUE, Empty))
Units397 == <<4588, 55407, 9, 110>>
Units398 == StringUnits("c.charCodeAt")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units397, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units398)
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_7(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 128, 147>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_8(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrowjclcod4f_8(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Objectjclcod4f_10(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), Ok(o.s, Str(Units281))) IN IF IsAbrupt(p1) THEN p1 ELSE
  LET p2 == CreateDataThen(Val(o), Str(Units16), Ok(p1.s, Str(Units20))) IN IF IsAbrupt(p2) THEN p2 ELSE
  Ok(p2.s, Val(o))
Argumentsjclcod4f_11(s, ctx) ==
  LET a2 == Objectjclcod4f_10(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units329), Val(a2)>>)
MemberValuejclcod4f_12(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units149, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units136), pos)
Units399 == <<4588, 55407, 9, 15>>
Memberjclcod4f_13(s, ctx) ==
  LET r == MemberValuejclcod4f_12(s, ctx, Units399) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units357), TRUE, Empty))
Units400 == <<4588, 55407, 9, 24>>
Units401 == StringUnits("ka.localize.dayPeriod")
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units400, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx), Units401)
Units402 == StringUnits("split")
Memberjclcod4f_15(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_14(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units402), TRUE, Empty))
Units403 == <<4588, 55407, 9, 89>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units403, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>))
Units404 == StringUnits("map")
Memberjclcod4f_17(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units404), TRUE, Empty))
Units405 == <<4588, 55407, 9, 99>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units405, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx))
Units406 == StringUnits("join")
Memberjclcod4f_19(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units406), TRUE, Empty))
Units407 == <<4588, 55407, 9, 125>>
Units408 == StringUnits(",")
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units407, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units408)>>))
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units217, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_20(t.s, ctx)))
Units409 == StringUnits("4316,4304,4328,4323,4304,4307,4326,4308,4309,4312")
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units392, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units409)))
Statementsjclcod4f_23(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_21(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_22(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 227>>, naming |-> [naming |-> "static", sfi |-> Units393, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_24(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units393, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_24(l1.s, ctx, Str(Units393))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units410 == <<4588, 55407, 15, 108>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units410, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>), Units398)
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_28(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 353, 372>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_30(s, ctx) ==
  LET a1 == Arrowjclcod4f_29(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Argumentsjclcod4f_32(s, ctx) ==
  LET a2 == Objectjclcod4f_10(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units331), Val(a2)>>)
Units411 == <<4588, 55407, 15, 15>>
Memberjclcod4f_34(s, ctx) ==
  LET r == MemberValuejclcod4f_12(s, ctx, Units411) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units357), TRUE, Empty))
Units412 == <<4588, 55407, 15, 24>>
Calljclcod4f_35(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units412, Val(c).f, Val(c).this, Argumentsjclcod4f_32(c.s, ctx), Units401)
Memberjclcod4f_36(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_35(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units402), TRUE, Empty))
Units413 == <<4588, 55407, 15, 87>>
Calljclcod4f_37(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_36(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units413, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<>>)>>))
Memberjclcod4f_38(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_37(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units404), TRUE, Empty))
Units414 == <<4588, 55407, 15, 97>>
Calljclcod4f_39(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_38(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units414, Val(c).f, Val(c).this, Argumentsjclcod4f_30(c.s, ctx))
Memberjclcod4f_40(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units406), TRUE, Empty))
Units415 == <<4588, 55407, 15, 123>>
Calljclcod4f_41(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_40(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units415, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units408)>>))
Assignjclcod4f_42(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units217, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_41(t.s, ctx)))
Units416 == StringUnits("4321,4304,4326,4304,4315,4317")
Assignjclcod4f_43(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units392, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units416)))
Statementsjclcod4f_44(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_42(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_43(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 228, 432>>, naming |-> [naming |-> "static", sfi |-> Units394, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units394, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units394))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_47(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units391, TRUE, <<>>))
Binaryjclcod4f_48(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units217, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units392, TRUE, <<>>))
Logicaljclcod4f_49(s, ctx) ==
  LET r == Unaryjclcod4f_47(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_48(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 433, 468>>, naming |-> [naming |-> "static", sfi |-> Units395, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_50(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_51(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units395, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_50(l1.s, ctx, Str(Units395))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_23(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_44(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_49(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 104, 111, 119, 65, 102, 116, 101, 114, 110, 111, 111, 110>>, converted, {})
showAfternoon == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 104, 111, 119, 69, 118, 101, 110, 105, 110, 103>>, converted, {})
showEvening == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 97, 98, 101, 108, 77, 97, 116, 99, 104, 101, 115, 80, 101, 114, 105, 111, 100>>, converted.args)
labelMatchesPeriod == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ showAfternoon
        \/ showEvening
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1400
Units476 == StringUnits("ZoneOffset")
Membernve86xys_1345(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units506, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units193), TRUE, Empty))
Units843 == StringUnits("LocalDateTime.of")
Units884 == StringUnits("query")
Units909 == StringUnits("zone")
Membernve86xys_1582(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units957, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units964), TRUE, Empty))
Membernve86xys_1588(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units476, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units409), TRUE, Empty))
Units1010 == StringUnits("atZone")
Units1183 == StringUnits("result")
Units1255 == StringUnits("ofHours")
Membernve86xys_3832(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units881, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1915), TRUE, Empty))
Units2008 == StringUnits("TemporalQueries.offset")
Units2554 == StringUnits("id")
Units2845 == StringUnits("ZoneOffset.from")
Argumentsnve86xys_8679(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units909) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5961 == StringUnits("ZoneId.ofOffset")
Units9559 == StringUnits("GMT")
Units9640 == StringUnits("tested")
Units9641 == StringUnits("expected")
Units9642 == StringUnits("prefixedZone")
Units9643 == StringUnits("plainOffset")
Units9644 == StringUnits("sameOffset")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9640, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1183, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9641, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_5(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_6(s, ctx) ==
  LET a1 == Unaryjclcod4f_5(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_7(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units476, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1255), TRUE, Empty))
Units9645 == <<4588, 55407, 8, 50>>
Units9646 == StringUnits("ZoneOffset.ofHours")
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9645, Val(c).f, Val(c).this, Argumentsjclcod4f_6(c.s, ctx), Units9646)
Argumentsjclcod4f_9(s, ctx) ==
  LET a2 == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units9559), Val(a2)>>)
Units9647 == <<4588, 55407, 8, 23>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1582(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9647, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx), Units5961)
Declarejclcod4f_12(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units909, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_11(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units9648 == <<4588, 55407, 9, 33>>
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1345(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9648, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2026, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 9, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0])>>), Units843)
Memberjclcod4f_16(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1010), TRUE, Empty))
Units9649 == <<4588, 55407, 9, 55>>
Calljclcod4f_17(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_16(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units9649, Val(c).f, Val(c).this, Argumentsnve86xys_8679(c.s, ctx))
Units9650 == StringUnits("meeting")
Declarejclcod4f_18(s, ctx) ==
  LET l1 == Ok(s, LocalReference(2, TRUE, Units9650, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_17(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_19(s, ctx) ==
  LET a1 == LocalValue(s, 2, Units9650) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units9651 == <<4588, 55407, 10, 23>>
Calljclcod4f_21(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1588(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9651, Val(c).f, Val(c).this, Argumentsjclcod4f_19(c.s, ctx), Units2845)
Memberjclcod4f_22(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_21(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2554), TRUE, Empty))
Units9652 == <<4588, 55407, 10, 37>>
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_22(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units9652, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1183, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_23(t.s, ctx)))
Units9653 == <<4588, 55407, 11, 44>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_3832(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9653, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2008)
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_28(s, ctx) ==
  LET r == LocalValue(s, 2, Units9650) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units884), TRUE, Empty))
Units9654 == <<4588, 55407, 11, 22>>
Units9655 == StringUnits("meeting.query")
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9654, Val(c).f, Val(c).this, Argumentsjclcod4f_27(c.s, ctx), Units9655)
Memberjclcod4f_30(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_29(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2554), TRUE, Empty))
Units9656 == <<4588, 55407, 11, 54>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units9656, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units9641, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_31(t.s, ctx)))
Assignjclcod4f_33(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units9640, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Statementsjclcod4f_34(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_12(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_18(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_24(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_32(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  StatementResult(Assignjclcod4f_33(q4.s, ctx), Val(q4))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_34(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 258>>, naming |-> [naming |-> "static", sfi |-> Units9642, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_35(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_36(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9642, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_35(l1.s, ctx, Str(Units9642))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units9657 == <<4588, 55407, 16, 73>>
Calljclcod4f_40(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_7(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9657, Val(c).f, Val(c).this, Argumentsjclcod4f_6(c.s, ctx), Units9646)
Argumentsjclcod4f_41(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_40(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units9658 == <<4588, 55407, 16, 33>>
Calljclcod4f_43(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1345(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9658, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 2026, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 9, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0])>>), Units843)
Memberjclcod4f_44(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_43(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1010), TRUE, Empty))
Units9659 == <<4588, 55407, 16, 55>>
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_44(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units9659, Val(c).f, Val(c).this, Argumentsjclcod4f_41(c.s, ctx))
Declarejclcod4f_46(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units9650, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_45(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_47(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units9650) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units9660 == <<4588, 55407, 17, 23>>
Calljclcod4f_49(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_1588(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9660, Val(c).f, Val(c).this, Argumentsjclcod4f_47(c.s, ctx), Units2845)
Memberjclcod4f_50(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_49(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2554), TRUE, Empty))
Units9661 == <<4588, 55407, 17, 37>>
Calljclcod4f_51(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_50(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units9661, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_52(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1183, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_51(t.s, ctx)))
Units9662 == <<4588, 55407, 18, 44>>
Calljclcod4f_54(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_3832(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9662, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units2008)
Argumentsjclcod4f_55(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_54(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_56(s, ctx) ==
  LET r == LocalValue(s, 1, Units9650) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units884), TRUE, Empty))
Units9663 == <<4588, 55407, 18, 22>>
Calljclcod4f_57(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_56(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units9663, Val(c).f, Val(c).this, Argumentsjclcod4f_55(c.s, ctx), Units9655)
Memberjclcod4f_58(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_57(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units2554), TRUE, Empty))
Units9664 == <<4588, 55407, 18, 54>>
Calljclcod4f_59(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_58(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units9664, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_60(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units9641, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_59(t.s, ctx)))
Statementsjclcod4f_62(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_46(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_52(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_60(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_33(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_62(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 259, 471>>, naming |-> [naming |-> "static", sfi |-> Units9643, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_63(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_64(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9643, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_63(l1.s, ctx, Str(Units9643))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_65(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units9640, TRUE, <<>>))
Binaryjclcod4f_66(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1183, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units9641, TRUE, <<>>))
Logicaljclcod4f_67(s, ctx) ==
  LET r == Unaryjclcod4f_65(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_66(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 472, 507>>, naming |-> [naming |-> "static", sfi |-> Units9644, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_68(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_69(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units9644, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_68(l1.s, ctx, Str(Units9644))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_67(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 114, 101, 102, 105, 120, 101, 100, 90, 111, 110, 101>>, converted, {})
prefixedZone == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 108, 97, 105, 110, 79, 102, 102, 115, 101, 116>>, converted, {})
plainOffset == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 97, 109, 101, 79, 102, 102, 115, 101, 116>>, converted.args)
sameOffset == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ prefixedZone
        \/ plainOffset
Spec == /\ Init
        /\ [][Next]_vars
====
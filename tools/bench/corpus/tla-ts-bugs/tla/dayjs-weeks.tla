---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 104
Units45 == StringUnits("date")
Units65 == StringUnits("add")
Units95 == StringUnits("day")
Units96 == StringUnits("week")
Units349 == StringUnits("subtract")
Units435 == StringUnits("diff")
Units496 == StringUnits("undefined")
Units506 == StringUnits("dayjs")
Units540 == StringUnits("days")
Units545 == StringUnits("weeks")
Units571 == StringUnits("Object")
Units753 == StringUnits("duration")
Units804 == StringUnits("clockless")
Units805 == StringUnits("expected")
Units806 == StringUnits("move")
Units807 == StringUnits("addSevenDays")
Units808 == StringUnits("movesOneWeek")
Binaryjclcod4f_2(s, ctx) ==
  LET r == LocalValue(s, 1, Units45) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units496, TRUE, <<>>))
Conditionaljclcod4f_3(s, ctx) ==
  LET r == Binaryjclcod4f_2(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])) ELSE LocalValue(r.s, 1, Units45)
Argumentsjclcod4f_4(s, ctx) ==
  LET a1 == Conditionaljclcod4f_3(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units809 == <<4588, 55407, 4, 52>>
Calljclcod4f_5(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units506, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units809, Val(c), Undefined, Argumentsjclcod4f_4(c.s, ctx), Units506)
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == GetValueThen(Calljclcod4f_5(s, bodyCtx)) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 55>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_6(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Arrowjclcod4f_6(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == IdentifierValue(a1.s, ctx.lex, Units506, TRUE, <<>>) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units810 == StringUnits("assign")
Memberjclcod4f_8(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units571, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units810), TRUE, Empty))
Units811 == <<4588, 55407, 4, 26>>
Units812 == StringUnits("Object.assign")
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units811, Val(c).f, Val(c).this, Argumentsjclcod4f_7(c.s, ctx), Units812)
Declarejclcod4f_10(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units804, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_9(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units540, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units805, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units816 == <<4588, 55407, 11, 17>>
Units817 == StringUnits("2024-01-01")
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units506, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units816, Val(c), Undefined, Ok(c.s, <<Str(Units817)>>), Units506)
Units818 == StringUnits("start")
Declarejclcod4f_18(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units818, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_17(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Memberjclcod4f_19(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units804, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units753), TRUE, Empty))
Units819 == <<4588, 55407, 12, 32>>
Units820 == StringUnits("clockless.duration")
Calljclcod4f_20(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units819, Val(c).f, Val(c).this, Ok(c.s, <<Str(<<80, 49, 87>>)>>), Units820)
Objectjclcod4f_21(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units545), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == Objectjclcod4f_21(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units821 == <<4588, 55407, 12, 60>>
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units821, Val(c).f, Val(c).this, Argumentsjclcod4f_22(c.s, ctx), Units820)
Conditionaljclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 1, <<105, 115, 111>>) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_20(r.s, ctx)) ELSE GetValueThen(Calljclcod4f_24(r.s, ctx))
Declarejclcod4f_26(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units96, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_25(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_27(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units818) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Str(Units95)>>)
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == LocalValue(s, 4, Units96) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_29(s, ctx) ==
  LET r == LocalValue(s, 3, Units818) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units349), TRUE, Empty))
Units822 == <<4588, 55407, 13, 28>>
Units823 == StringUnits("start.subtract")
Calljclcod4f_30(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_29(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units822, Val(c).f, Val(c).this, Argumentsjclcod4f_28(c.s, ctx), Units823)
Memberjclcod4f_32(s, ctx) ==
  LET r == LocalValue(s, 3, Units818) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units65), TRUE, Empty))
Units824 == <<4588, 55407, 13, 51>>
Units825 == StringUnits("start.add")
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units824, Val(c).f, Val(c).this, Argumentsjclcod4f_28(c.s, ctx), Units825)
Conditionaljclcod4f_34(s, ctx) ==
  LET r == LocalValue(s, 2, Units349) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_30(r.s, ctx)) ELSE GetValueThen(Calljclcod4f_33(r.s, ctx))
Memberjclcod4f_35(s, ctx) ==
  LET r == Conditionaljclcod4f_34(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units435), TRUE, Empty))
Units826 == <<4588, 55407, 13, 62>>
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units826, Val(c).f, Val(c).this, Argumentsjclcod4f_27(c.s, ctx))
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units540, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_36(t.s, ctx)))
Unaryjclcod4f_38(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0])))
Conditionaljclcod4f_39(s, ctx) ==
  LET r == LocalValue(s, 2, Units349) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Unaryjclcod4f_38(r.s, ctx) ELSE Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0]))
Assignjclcod4f_40(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units805, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Conditionaljclcod4f_39(t.s, ctx))
Statementsjclcod4f_41(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_18(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_26(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_37(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_40(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_41(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 56, 328>>, naming |-> [naming |-> "static", sfi |-> Units806, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_42(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_43(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units806, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_42(l1.s, ctx, Str(Units806))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units827 == <<4588, 55407, 18, 17>>
Calljclcod4f_44(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units506, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units827, Val(c), Undefined, Ok(c.s, <<Str(Units817)>>), Units506)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units818, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_44(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_46(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units818) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Str(Units95)>>)
Objectjclcod4f_47(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units540), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_48(s, ctx) ==
  LET a1 == Objectjclcod4f_47(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units828 == <<4588, 55407, 19, 30>>
Calljclcod4f_50(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_19(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units828, Val(c).f, Val(c).this, Argumentsjclcod4f_48(c.s, ctx), Units820)
Argumentsjclcod4f_51(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_50(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Memberjclcod4f_52(s, ctx) ==
  LET r == LocalValue(s, 1, Units818) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units65), TRUE, Empty))
Units829 == <<4588, 55407, 19, 16>>
Calljclcod4f_53(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_52(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units829, Val(c).f, Val(c).this, Argumentsjclcod4f_51(c.s, ctx), Units825)
Memberjclcod4f_54(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_53(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units435), TRUE, Empty))
Units830 == <<4588, 55407, 19, 53>>
Calljclcod4f_55(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_54(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units830, Val(c).f, Val(c).this, Argumentsjclcod4f_46(c.s, ctx))
Assignjclcod4f_56(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units540, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_55(t.s, ctx)))
Assignjclcod4f_57(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units805, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0])))
Statementsjclcod4f_58(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_45(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_56(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_57(q2.s, ctx), Val(q2))
Bodyjclcod4f_3(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_58(s, bodyCtx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 329, 462>>, naming |-> [naming |-> "static", sfi |-> Units807, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_59(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_60(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units807, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_59(l1.s, ctx, Str(Units807))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_61(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units540, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units805, TRUE, <<>>))
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 463, 485>>, naming |-> [naming |-> "static", sfi |-> Units808, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_62(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_63(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units808, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_62(l1.s, ctx, Str(Units808))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_3([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Binaryjclcod4f_61(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
            e2 == Convert1(e1.s, a[3])
        IN [s |-> e2.s, args |-> <<e1.v, e2.v>>]
  IN FaultActionOf(s, <<109, 111, 118, 101>>, converted, {}, a, "move throws: ", ", at model.ts:10")
move(iso, subtract) == heap' \in ApplyTo(Step2, <<heap, iso, subtract>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 100, 100, 83, 101, 118, 101, 110, 68, 97, 121, 115>>, converted, {}, a, "addSevenDays throws: ", ", at model.ts:17")
addSevenDays == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 111, 118, 101, 115, 79, 110, 101, 87, 101, 101, 107>>, converted.args)
movesOneWeek == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ \E iso \in BOOLEAN, subtract \in BOOLEAN : move(iso, subtract)
        \/ addSevenDays
Spec == /\ Init
        /\ [][Next]_vars
====
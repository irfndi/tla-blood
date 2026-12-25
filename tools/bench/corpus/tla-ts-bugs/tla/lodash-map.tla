---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 534
Units234 == StringUnits("0")
Units236 == StringUnits("1")
Units887 == StringUnits("entries")
Units1072 == StringUnits("Map")
Units1747 == StringUnits("isEqual")
Units3769 == StringUnits("tested")
Units3770 == StringUnits("isEqualMap")
Units3771 == StringUnits("swapped")
Units1989 == StringUnits("compare")
Units3772 == StringUnits("respectsKeys")
Declarejclcod4f_14(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3769, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3770, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_16(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3771, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units3778 == StringUnits("red")
Units3779 == StringUnits("blue")
Arrayjclcod4f_17(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units234), Ok(a.s, Str(Units3778))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units236), Ok(e1.s, Str(Units3779))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units3780 == StringUnits("gold")
Units3781 == StringUnits("green")
Arrayjclcod4f_18(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units234), Ok(a.s, Str(Units3780))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units236), Ok(e1.s, Str(Units3781))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Arrayjclcod4f_19(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units234), Arrayjclcod4f_17(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units236), Arrayjclcod4f_18(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == Arrayjclcod4f_19(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3782 == <<4588, 55407, 13, 20>>
Newjclcod4f_21(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1072, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units3782, Val(r), Argumentsjclcod4f_20(r.s, ctx), Units1072)
Units3783 == StringUnits("original")
Declarejclcod4f_22(s, ctx) ==
  LET l1 == Ok(s, LocalReference(3, TRUE, Units3783, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Newjclcod4f_21(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_23(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units234), Ok(a.s, Str(Units3779))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units236), Ok(e1.s, Str(Units3778))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units3383 == StringUnits("swap")
Conditionaljclcod4f_25(s, ctx) ==
  LET r == LocalValue(s, 1, Units3383) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN Arrayjclcod4f_23(r.s, ctx) ELSE Arrayjclcod4f_17(r.s, ctx)
Units3784 == StringUnits("pair")
Declarejclcod4f_26(s, ctx) ==
  LET l1 == Ok(s, LocalReference(4, TRUE, Units3784, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Conditionaljclcod4f_25(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_28(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units234), LocalValue(a.s, 4, Units3784)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units236), Arrayjclcod4f_18(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Declarejclcod4f_29(s, ctx) ==
  LET l1 == Ok(s, LocalReference(5, TRUE, Units887, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_28(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_30(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3771, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), LocalValue(t.s, 1, Units3383))
Units3785 == StringUnits("reverse")
Memberjclcod4f_31(s, ctx) ==
  LET r == LocalValue(s, 5, Units887) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units3785), TRUE, Empty))
Units3786 == <<4588, 55407, 20, 60>>
Units3787 == StringUnits("entries.reverse")
Calljclcod4f_32(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3786, Val(c).f, Val(c).this, Ok(c.s, <<>>), Units3787)
Conditionaljclcod4f_33(s, ctx) ==
  LET r == LocalValue(s, 2, Units3785) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN GetValueThen(Calljclcod4f_32(r.s, ctx)) ELSE LocalValue(r.s, 5, Units887)
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == Conditionaljclcod4f_33(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units3788 == <<4588, 55407, 20, 34>>
Newjclcod4f_35(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1072, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units3788, Val(r), Argumentsjclcod4f_34(r.s, ctx), Units1072)
Argumentsjclcod4f_36(s, ctx) ==
  LET a1 == LocalValue(s, 3, Units3783) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Newjclcod4f_35(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units3789 == <<4588, 55407, 20, 16>>
Calljclcod4f_37(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units1747, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units3789, Val(c), Undefined, Argumentsjclcod4f_36(c.s, ctx), Units1747)
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3770, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_37(t.s, ctx)))
Assignjclcod4f_39(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units3769, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Statementsjclcod4f_40(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_22(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Declarejclcod4f_26(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Declarejclcod4f_29(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  LET q4 == StatementResult(Assignjclcod4f_30(q3.s, ctx), Val(q3)) IN IF IsAbrupt(q4) THEN q4 ELSE
  LET q5 == StatementResult(Assignjclcod4f_38(q4.s, ctx), Val(q4)) IN IF IsAbrupt(q5) THEN q5 ELSE
  StatementResult(Assignjclcod4f_39(q5.s, ctx), Val(q5))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_40(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 1, 376>>, naming |-> [naming |-> "static", sfi |-> Units1989, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1989, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units1989))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_43(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3769, TRUE, <<>>))
Unaryjclcod4f_44(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units3771, TRUE, <<>>))
Binaryjclcod4f_45(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units3770, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Unaryjclcod4f_44(r.s, ctx))
Logicaljclcod4f_46(s, ctx) ==
  LET r == Unaryjclcod4f_43(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_45(r.s, ctx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 377, 416>>, naming |-> [naming |-> "static", sfi |-> Units3772, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_47(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_48(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units3772, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_47(l1.s, ctx, Str(Units3772))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2), Empty, Empty, Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_46(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step2(a) ==
  LET s == StepStart(a[1])
      converted == LET e1 == Convert1(s, a[2])
            e2 == Convert1(e1.s, a[3])
        IN [s |-> e2.s, args |-> <<e1.v, e2.v>>]
  IN FaultActionOf(s, <<99, 111, 109, 112, 97, 114, 101>>, converted, {}, a, "compare throws: ", ", at model.ts:12")
compare(swap, reverse) == heap' \in ApplyTo(Step2, <<heap, swap, reverse>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 101, 115, 112, 101, 99, 116, 115, 75, 101, 121, 115>>, converted.args)
respectsKeys == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \E swap \in BOOLEAN, reverse \in BOOLEAN : compare(swap, reverse)
Spec == /\ Init
        /\ [][Next]_vars
====
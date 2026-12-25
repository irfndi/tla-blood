---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 67
Units24 == StringUnits("x")
Units25 == StringUnits("y")
MemberValuenve86xys_34(s, ctx, pos) ==
  LET r == IdentifierValue(s, ctx.lex, Units7, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(<<80, 73>>), pos)
Units499 == StringUnits("arcNearestPoint")
Units526 == StringUnits("tested")
Units527 == StringUnits("result")
Units528 == StringUnits("expected")
Units529 == StringUnits("atCenter")
Units530 == StringUnits("onRim")
Units531 == StringUnits("squaredRadius")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units526, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units527, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units528, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units526, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units532 == <<4588, 55407, 9, 70>>
Binaryjclcod4f_7(s, ctx) ==
  LET r == MemberValuenve86xys_34(s, ctx, Units532) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_8(s, ctx) ==
  LET a7 == Binaryjclcod4f_7(s, ctx) IN IF IsAbrupt(a7) THEN a7 ELSE
  Ok(a7.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a7), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Units533 == <<4588, 55407, 9, 31>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units499, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units533, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units499)
Units534 == StringUnits("p")
Declarejclcod4f_10(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units534, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_9(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
MemberValuejclcod4f_11(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units534) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units24), pos)
Units535 == <<4588, 55407, 9, 101>>
Units536 == <<4588, 55407, 9, 107>>
Binaryjclcod4f_13(s, ctx) ==
  LET r == MemberValuejclcod4f_11(s, ctx, Units535) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", MemberValuejclcod4f_11(r.s, ctx, Units536))
MemberValuejclcod4f_14(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units534) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units25), pos)
Units537 == <<4588, 55407, 9, 113>>
Units538 == <<4588, 55407, 9, 119>>
Binaryjclcod4f_16(s, ctx) ==
  LET r == MemberValuejclcod4f_14(s, ctx, Units537) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", MemberValuejclcod4f_14(r.s, ctx, Units538))
Binaryjclcod4f_17(s, ctx) ==
  LET r == Binaryjclcod4f_13(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Binaryjclcod4f_16(r.s, ctx))
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == Binaryjclcod4f_17(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units539 == StringUnits("String")
Units540 == <<4588, 55407, 9, 92>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units539, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units540, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units539)
Statementsjclcod4f_20(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_10(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_19(q1.s, ctx))), Val(q1))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_20(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 38, 148>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Units541 == <<4588, 55407, 9, 125>>
Calljclcod4f_22(s, ctx) ==
  LET c == CalleeThen(Arrowjclcod4f_21(s, ctx, EmptyStr)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units541, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units527, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_22(t.s, ctx)))
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units528, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<50, 53>>)))
Statementsjclcod4f_25(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_23(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_24(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 173>>, naming |-> [naming |-> "static", sfi |-> Units529, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_26(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_27(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units529, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_26(l1.s, ctx, Str(Units529))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units542 == <<4588, 55407, 15, 70>>
Binaryjclcod4f_30(s, ctx) ==
  LET r == MemberValuenve86xys_34(s, ctx, Units542) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_31(s, ctx) ==
  LET a7 == Binaryjclcod4f_30(s, ctx) IN IF IsAbrupt(a7) THEN a7 ELSE
  Ok(a7.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]), Val(a7), Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0])>>)
Units543 == <<4588, 55407, 15, 31>>
Calljclcod4f_32(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units499, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units543, Val(c), Undefined, Argumentsjclcod4f_31(c.s, ctx), Units499)
Declarejclcod4f_33(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units534, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), GetValueThen(Calljclcod4f_32(l1.s, ctx))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units544 == <<4588, 55407, 15, 101>>
Units545 == <<4588, 55407, 15, 107>>
Binaryjclcod4f_36(s, ctx) ==
  LET r == MemberValuejclcod4f_11(s, ctx, Units544) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", MemberValuejclcod4f_11(r.s, ctx, Units545))
Units546 == <<4588, 55407, 15, 113>>
Units547 == <<4588, 55407, 15, 119>>
Binaryjclcod4f_39(s, ctx) ==
  LET r == MemberValuejclcod4f_14(s, ctx, Units546) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", MemberValuejclcod4f_14(r.s, ctx, Units547))
Binaryjclcod4f_40(s, ctx) ==
  LET r == Binaryjclcod4f_36(s, ctx) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Binaryjclcod4f_39(r.s, ctx))
Argumentsjclcod4f_41(s, ctx) ==
  LET a1 == Binaryjclcod4f_40(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units548 == <<4588, 55407, 15, 92>>
Calljclcod4f_42(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units539, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units548, Val(c), Undefined, Argumentsjclcod4f_41(c.s, ctx), Units539)
Statementsjclcod4f_43(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_33(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_42(q1.s, ctx))), Val(q1))
Bodyjclcod4f_4(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_43(s, bodyCtx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 211, 321>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Units549 == <<4588, 55407, 15, 125>>
Calljclcod4f_45(s, ctx) ==
  LET c == CalleeThen(Arrowjclcod4f_44(s, ctx, EmptyStr)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units549, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units527, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_45(t.s, ctx)))
Statementsjclcod4f_48(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_46(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_24(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 174, 346>>, naming |-> [naming |-> "static", sfi |-> Units530, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_49(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_50(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units530, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_49(l1.s, ctx, Str(Units530))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_51(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units526, TRUE, <<>>))
Binaryjclcod4f_52(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units527, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units528, TRUE, <<>>))
Logicaljclcod4f_53(s, ctx) ==
  LET r == Unaryjclcod4f_51(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_52(r.s, ctx)
CodeRecordjclcod4f_5 == [id |-> CodeBasejclcod4f + 5, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 347, 382>>, naming |-> [naming |-> "static", sfi |-> Units531, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_54(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_5, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_55(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units531, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_54(l1.s, ctx, Str(Units531))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_25(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_48(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_4([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_5(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_53(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<97, 116, 67, 101, 110, 116, 101, 114>>, converted, {})
atCenter == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<111, 110, 82, 105, 109>>, converted, {})
onRim == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<115, 113, 117, 97, 114, 101, 100, 82, 97, 100, 105, 117, 115>>, converted.args)
squaredRadius == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ atCenter
        \/ onRim
Spec == /\ Init
        /\ [][Next]_vars
====
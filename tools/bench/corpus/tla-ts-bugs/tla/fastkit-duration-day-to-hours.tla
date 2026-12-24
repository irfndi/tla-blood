---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 14
Units5 == StringUnits("Duration")
Units31 == StringUnits("minutes")
Units33 == StringUnits("hours")
Units35 == StringUnits("days")
Units55 == StringUnits("tested")
Units56 == StringUnits("result")
Units57 == StringUnits("expected")
Units58 == StringUnits("hoursInDay")
Units59 == StringUnits("minutesInDay")
Units60 == StringUnits("dayConversionsMatch")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units55, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units56, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units57, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units55, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Memberjclcod4f_6(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units5, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units35), TRUE, Empty))
Units61 == <<4588, 55407, 9, 28>>
Units62 == StringUnits("Duration.days")
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units61, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units62)
MemberValuejclcod4f_8(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units33), pos)
Units63 == <<4588, 55407, 9, 36>>
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == MemberValuejclcod4f_8(s, ctx, Units63) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units64 == StringUnits("String")
Units65 == <<4588, 55407, 9, 12>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units64, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units65, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units64)
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units56, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_10(t.s, ctx)))
Units66 == StringUnits("24")
Assignjclcod4f_12(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units57, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units66)))
Statementsjclcod4f_13(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_12(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 88>>, naming |-> [naming |-> "static", sfi |-> Units58, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_14(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units58, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_14(l1.s, ctx, Str(Units58))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units67 == <<4588, 55407, 15, 28>>
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_6(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units67, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>), Units62)
MemberValuejclcod4f_19(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_18(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units31), pos)
Units68 == <<4588, 55407, 15, 36>>
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == MemberValuejclcod4f_19(s, ctx, Units68) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units69 == <<4588, 55407, 15, 12>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units64, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units69, Val(c), Undefined, Argumentsjclcod4f_20(c.s, ctx), Units64)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units56, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_21(t.s, ctx)))
Units70 == StringUnits("1440")
Assignjclcod4f_23(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units57, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units70)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_22(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_23(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 89, 180>>, naming |-> [naming |-> "static", sfi |-> Units59, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units59, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units59))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_27(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units55, TRUE, <<>>))
Binaryjclcod4f_28(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units56, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units57, TRUE, <<>>))
Logicaljclcod4f_29(s, ctx) ==
  LET r == Unaryjclcod4f_27(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_28(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 181, 216>>, naming |-> [naming |-> "static", sfi |-> Units60, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_30(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units60, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_30(l1.s, ctx, Str(Units60))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_13(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_24(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_29(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<104, 111, 117, 114, 115, 73, 110, 68, 97, 121>>, converted, {})
hoursInDay == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<109, 105, 110, 117, 116, 101, 115, 73, 110, 68, 97, 121>>, converted, {})
minutesInDay == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<100, 97, 121, 67, 111, 110, 118, 101, 114, 115, 105, 111, 110, 115, 77, 97, 116, 99, 104>>, converted.args)
dayConversionsMatch == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ hoursInDay
        \/ minutesInDay
Spec == /\ Init
        /\ [][Next]_vars
====
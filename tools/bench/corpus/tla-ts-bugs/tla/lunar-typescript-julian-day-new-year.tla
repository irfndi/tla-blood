---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 889
Units2282 == StringUnits("String")
Units2653 == StringUnits("result")
Units5405 == StringUnits("toYmdHms")
Membernve86xys_5546(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units30, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units5963), TRUE, Empty))
Units5965 == StringUnits("Solar.fromJulianDay")
Units12926 == StringUnits("tested")
Units12927 == StringUnits("expected")
Units12928 == StringUnits("yearEnd")
Units12929 == StringUnits("dayBefore")
Units12930 == StringUnits("roundedMidnight")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12926, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2653, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12927, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12926, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units12931 == <<4588, 55407, 10, 27>>
Units12932 == <<30621, 32767, 5420, 150>>
Calljclcod4f_7(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_5546(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12931, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units12932, e |-> -31])>>), Units5965)
Memberjclcod4f_8(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units5405), TRUE, Empty))
Units12933 == <<4588, 55407, 10, 57>>
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units12933, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units12934 == <<4588, 55407, 10, 14>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2282, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12934, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units2282)
Assignjclcod4f_12(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2653, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_11(t.s, ctx)))
Statementsjclcod4f_13(s, ctx) ==
  StatementResult(Assignjclcod4f_12(s, ctx), Empty)
Units12935 == StringUnits("error")
Units12936 == StringUnits("message")
MemberValuejclcod4f_14(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units12935) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units12936), pos)
Units12937 == <<4588, 55407, 12, 27>>
Argumentsjclcod4f_15(s, ctx) ==
  LET a1 == MemberValuejclcod4f_14(s, ctx, Units12937) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units12938 == <<4588, 55407, 12, 14>>
Calljclcod4f_16(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2282, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12938, Val(c), Undefined, Argumentsjclcod4f_15(c.s, ctx), Units2282)
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2653, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_16(t.s, ctx)))
Statementsjclcod4f_18(s, ctx) ==
  StatementResult(Assignjclcod4f_17(s, ctx), Empty)
Tryjclcod4f_19(s, ctx) ==
  LET r == Statementsjclcod4f_13(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_18(LocalInitialize(r.s, 1, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Units12939 == StringUnits("2024-01-01 00:00:00")
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12927, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units12939)))
Statementsjclcod4f_21(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Tryjclcod4f_19(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_20(q2.s, ctx), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_21(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 199>>, naming |-> [naming |-> "static", sfi |-> Units12928, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_22(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_23(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12928, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_22(l1.s, ctx, Str(Units12928))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units12940 == <<4588, 55407, 20, 27>>
Units12941 == <<30621, 32767, 5418, 150>>
Calljclcod4f_26(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_5546(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12940, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units12941, e |-> -31])>>), Units5965)
Memberjclcod4f_27(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_26(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units5405), TRUE, Empty))
Units12942 == <<4588, 55407, 20, 57>>
Calljclcod4f_28(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_27(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units12942, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_28(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units12943 == <<4588, 55407, 20, 14>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2282, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12943, Val(c), Undefined, Argumentsjclcod4f_29(c.s, ctx), Units2282)
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2653, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_30(t.s, ctx)))
Statementsjclcod4f_32(s, ctx) ==
  StatementResult(Assignjclcod4f_31(s, ctx), Empty)
Units12944 == <<4588, 55407, 22, 27>>
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == MemberValuejclcod4f_14(s, ctx, Units12944) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units12945 == <<4588, 55407, 22, 14>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units2282, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units12945, Val(c), Undefined, Argumentsjclcod4f_34(c.s, ctx), Units2282)
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2653, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Statementsjclcod4f_37(s, ctx) ==
  StatementResult(Assignjclcod4f_36(s, ctx), Empty)
Tryjclcod4f_38(s, ctx) ==
  LET r == Statementsjclcod4f_32(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_37(LocalInitialize(r.s, 1, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Units12946 == StringUnits("2023-12-31 00:00:00")
Assignjclcod4f_39(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units12927, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units12946)))
Statementsjclcod4f_40(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Tryjclcod4f_38(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_39(q2.s, ctx), Val(q2))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_40(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 200, 398>>, naming |-> [naming |-> "static", sfi |-> Units12929, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12929, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units12929))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_43(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units12926, TRUE, <<>>))
Binaryjclcod4f_44(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2653, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units12927, TRUE, <<>>))
Logicaljclcod4f_45(s, ctx) ==
  LET r == Unaryjclcod4f_43(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_44(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 399, 434>>, naming |-> [naming |-> "static", sfi |-> Units12930, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_46(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_47(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units12930, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_46(l1.s, ctx, Str(Units12930))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_45(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<121, 101, 97, 114, 69, 110, 100>>, converted, {})
yearEnd == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<100, 97, 121, 66, 101, 102, 111, 114, 101>>, converted, {})
dayBefore == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<114, 111, 117, 110, 100, 101, 100, 77, 105, 100, 110, 105, 103, 104, 116>>, converted.args)
roundedMidnight == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ yearEnd
        \/ dayBefore
Spec == /\ Init
        /\ [][Next]_vars
====
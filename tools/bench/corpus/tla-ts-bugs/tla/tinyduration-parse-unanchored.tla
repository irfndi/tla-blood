---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 4
Units38 == StringUnits("parse")
Units102 == StringUnits("tested")
Units103 == StringUnits("order")
Units104 == StringUnits("trailing")
Units105 == StringUnits("valid")
Units106 == StringUnits("didCheckValid")
Units107 == StringUnits("run")
Units108 == StringUnits("checkInvalid")
Units109 == StringUnits("checkValid")
Units110 == StringUnits("invalidDurationsThrow")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units102, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units103, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units104, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_5(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units105, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_6(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units106, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units111 == StringUnits("text")
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units111) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units112 == <<4588, 55407, 11, 27>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units38, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units112, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units38)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units113 == StringUnits("JSON")
Units114 == StringUnits("stringify")
Memberjclcod4f_10(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units113, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units114), TRUE, Empty))
Units115 == <<4588, 55407, 11, 17>>
Units116 == StringUnits("JSON.stringify")
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units115, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx), Units116)
Statementsjclcod4f_12(s, ctx) ==
  StatementResult(ReturnValueThen(GetValueThen(Calljclcod4f_11(s, ctx))), Empty)
Units117 == StringUnits("throws")
Statementsjclcod4f_13(s, ctx) ==
  StatementResult(ReturnValueThen(Ok(s, Str(Units117))), Empty)
Tryjclcod4f_14(s, ctx) ==
  LET r == Statementsjclcod4f_12(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_13(r.s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_15(s, ctx) ==
  StatementResult(Tryjclcod4f_14(s, ctx), Empty)
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_15(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 1, sourceText |-> <<300734575, 1, 106>>, naming |-> [naming |-> "static", sfi |-> Units107, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_16(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units107, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_16(l1.s, ctx, Str(Units107))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units102, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units118 == <<4588, 55407, 19, 11>>
Units119 == StringUnits("P1M1Y")
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units107, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units118, Val(c), Undefined, Ok(c.s, <<Str(Units119)>>), Units107)
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units103, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_19(t.s, ctx)))
Units120 == <<4588, 55407, 20, 14>>
Units121 == StringUnits("P1Dfoo")
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units107, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units120, Val(c), Undefined, Ok(c.s, <<Str(Units121)>>), Units107)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units104, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_21(t.s, ctx)))
Statementsjclcod4f_23(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_18(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_20(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_22(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 107, 184>>, naming |-> [naming |-> "static", sfi |-> Units108, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_24(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_25(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units108, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_24(l1.s, ctx, Str(Units108))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units106, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units122 == <<4588, 55407, 25, 11>>
Units123 == StringUnits("P1Y1M")
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units107, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units122, Val(c), Undefined, Ok(c.s, <<Str(Units123)>>), Units107)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units105, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Statementsjclcod4f_29(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_26(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  StatementResult(Assignjclcod4f_28(q1.s, ctx), Val(q1))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 185, 241>>, naming |-> [naming |-> "static", sfi |-> Units109, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_30(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units109, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_30(l1.s, ctx, Str(Units109))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_32(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units102, TRUE, <<>>))
Binaryjclcod4f_33(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units103, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units117)))
Binaryjclcod4f_34(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units104, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units117)))
Logicaljclcod4f_35(s, ctx) ==
  LET r == Binaryjclcod4f_33(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_34(r.s, ctx)
Logicaljclcod4f_36(s, ctx) ==
  LET r == Unaryjclcod4f_32(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_35(r.s, ctx)
Unaryjclcod4f_37(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units106, TRUE, <<>>))
Units124 == StringUnits("{\"years\":1,\"months\":1}")
Binaryjclcod4f_38(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units105, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", Ok(r.s, Str(Units124)))
Logicaljclcod4f_39(s, ctx) ==
  LET r == Unaryjclcod4f_37(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_38(r.s, ctx)
Logicaljclcod4f_40(s, ctx) ==
  LET r == Logicaljclcod4f_36(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ~ToBooleanValue(Val(r)) THEN r ELSE Logicaljclcod4f_39(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 242, 367>>, naming |-> [naming |-> "static", sfi |-> Units110, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_41(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_42(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units110, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_41(l1.s, ctx, Str(Units110))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Arg(args, 1)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_23(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_29(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_40(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 73, 110, 118, 97, 108, 105, 100>>, converted, {}, a, "checkInvalid throws: ", ", at model.ts:17")
checkInvalid == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 86, 97, 108, 105, 100>>, converted, {}, a, "checkValid throws: ", ", at model.ts:23")
checkValid == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<105, 110, 118, 97, 108, 105, 100, 68, 117, 114, 97, 116, 105, 111, 110, 115, 84, 104, 114, 111, 119>>, converted.args)
invalidDurationsThrow == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkInvalid
        \/ checkValid
Spec == /\ Init
        /\ [][Next]_vars
====
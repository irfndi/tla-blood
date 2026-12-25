---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 49
Units56 == StringUnits("0")
Units130 == StringUnits("String")
Unarynve86xys_708(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units491 == StringUnits("dlinspace")
Units507 == StringUnits("tested")
Units508 == StringUnits("result")
Units509 == StringUnits("expected")
Units510 == StringUnits("wideInterval")
Units511 == StringUnits("unitInterval")
Units512 == StringUnits("centerIsZero")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units507, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units508, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units509, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units507, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units513 == <<24133, 14430, 14750, 4>>
Unaryjclcod4f_6(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units513, e |-> 976])))
Units514 == StringUnits("Float64Array")
Units515 == <<4588, 55407, 9, 53>>
Newjclcod4f_7(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units514, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units515, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>), Units514)
Argumentsjclcod4f_8(s, ctx) ==
  LET a2 == Unaryjclcod4f_6(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a5 == Newjclcod4f_7(a2.s, ctx) IN IF IsAbrupt(a5) THEN a5 ELSE
  Ok(a5.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Val(a2), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units513, e |-> 976]), True, Val(a5), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>)
Units516 == <<4588, 55407, 9, 19>>
Calljclcod4f_9(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units491, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units516, Val(c), Undefined, Argumentsjclcod4f_8(c.s, ctx), Units491)
Memberjclcod4f_10(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units517 == <<4588, 55407, 9, 12>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units130, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units517, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units130)
Assignjclcod4f_13(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units508, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_12(t.s, ctx)))
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units509, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units56)))
Statementsjclcod4f_15(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_13(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_14(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 125>>, naming |-> [naming |-> "static", sfi |-> Units510, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_16(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_17(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units510, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_16(l1.s, ctx, Str(Units510))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units518 == <<4588, 55407, 15, 45>>
Newjclcod4f_20(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units514, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units518, Val(r), Ok(r.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>), Units514)
Argumentsjclcod4f_21(s, ctx) ==
  LET a2 == Unarynve86xys_708(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a5 == Newjclcod4f_20(a2.s, ctx) IN IF IsAbrupt(a5) THEN a5 ELSE
  Ok(a5.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]), Val(a2), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]), True, Val(a5), Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])>>)
Units519 == <<4588, 55407, 15, 19>>
Calljclcod4f_22(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units491, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units519, Val(c), Undefined, Argumentsjclcod4f_21(c.s, ctx), Units491)
Memberjclcod4f_23(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_22(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_24(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_23(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units520 == <<4588, 55407, 15, 12>>
Calljclcod4f_25(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units130, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units520, Val(c), Undefined, Argumentsjclcod4f_24(c.s, ctx), Units130)
Assignjclcod4f_26(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units508, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_25(t.s, ctx)))
Statementsjclcod4f_28(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_26(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_14(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 126, 242>>, naming |-> [naming |-> "static", sfi |-> Units511, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_29(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_30(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units511, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_29(l1.s, ctx, Str(Units511))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_31(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units507, TRUE, <<>>))
Binaryjclcod4f_32(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units508, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units509, TRUE, <<>>))
Logicaljclcod4f_33(s, ctx) ==
  LET r == Unaryjclcod4f_31(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_32(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 243, 278>>, naming |-> [naming |-> "static", sfi |-> Units512, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units512, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units512))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_15(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_28(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_33(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<119, 105, 100, 101, 73, 110, 116, 101, 114, 118, 97, 108>>, converted, {})
wideInterval == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<117, 110, 105, 116, 73, 110, 116, 101, 114, 118, 97, 108>>, converted, {})
unitInterval == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 101, 110, 116, 101, 114, 73, 115, 90, 101, 114, 111>>, converted.args)
centerIsZero == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ wideInterval
        \/ unitInterval
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 4
Units3 == StringUnits("d")
Units9 == StringUnits("i")
Units15 == StringUnits("lag")
Units16 == StringUnits("tested")
Units17 == StringUnits("result")
Units18 == StringUnits("expected")
Units19 == StringUnits("previousAverage")
Units20 == StringUnits("previousTotal")
Units21 == StringUnits("firstDayAverage")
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
Units22 == StringUnits("total")
Objectjclcod4f_6(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units22), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Objectjclcod4f_7(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units22), Ok(o.s, Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Arrayjclcod4f_8(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(<<48>>), Objectjclcod4f_6(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(<<49>>), Objectjclcod4f_7(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arrayjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
MemberValuejclcod4f_10(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units3) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units22), pos)
Binaryjclcod4f_11(s, ctx) ==
  LET r == LocalValue(s, 2, Units9) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "+", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units23 == <<4588, 55407, 9, 35>>
Binaryjclcod4f_12(s, ctx) ==
  LET r == MemberValuejclcod4f_10(s, ctx, Units23) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Binaryjclcod4f_11(r.s, ctx))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  LET e == Binaryjclcod4f_12(s, bodyCtx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 2, sourceText |-> <<300734575, 48, 74>>, naming |-> [naming |-> "anonymous", sfi |-> <<>>, inferred |-> <<>>], bare |-> TRUE]
Arrowjclcod4f_13(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == Arrowjclcod4f_13(s, ctx, EmptyStr) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units24 == <<4588, 55407, 9, 19>>
Calljclcod4f_15(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units15, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units24, Val(c), Undefined, Argumentsjclcod4f_14(c.s, ctx), Units15)
Units25 == <<4588, 55407, 9, 51>>
Calljclcod4f_16(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_15(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units25, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx))
Memberjclcod4f_17(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_16(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_18(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units26 == StringUnits("String")
Units27 == <<4588, 55407, 9, 12>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units26, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units27, Val(c), Undefined, Argumentsjclcod4f_18(c.s, ctx), Units26)
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units17, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_19(t.s, ctx)))
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units18, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(<<56>>)))
Statementsjclcod4f_22(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_20(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_21(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 127>>, naming |-> [naming |-> "static", sfi |-> Units19, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_23(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_24(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units19, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_23(l1.s, ctx, Str(Units19))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units28 == <<4588, 55407, 15, 19>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units15, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units28, Val(c), Undefined, Ok(c.s, <<Str(Units22)>>), Units15)
Units29 == <<4588, 55407, 15, 31>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Calljclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units29, Val(c).f, Val(c).this, Argumentsjclcod4f_9(c.s, ctx))
Memberjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_33(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units30 == <<4588, 55407, 15, 12>>
Calljclcod4f_34(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units26, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units30, Val(c), Undefined, Argumentsjclcod4f_33(c.s, ctx), Units26)
Assignjclcod4f_35(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units17, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_34(t.s, ctx)))
Statementsjclcod4f_37(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_35(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_21(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 128, 234>>, naming |-> [naming |-> "static", sfi |-> Units20, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_38(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_39(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units20, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_38(l1.s, ctx, Str(Units20))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_40(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units16, TRUE, <<>>))
Binaryjclcod4f_41(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units17, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units18, TRUE, <<>>))
Logicaljclcod4f_42(s, ctx) ==
  LET r == Unaryjclcod4f_40(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_41(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 235, 270>>, naming |-> [naming |-> "static", sfi |-> Units21, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_43(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_44(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units21, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_43(l1.s, ctx, Str(Units21))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_22(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Arg(args, 1), Arg(args, 2)>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_37(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_42(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 114, 101, 118, 105, 111, 117, 115, 65, 118, 101, 114, 97, 103, 101>>, converted, {})
previousAverage == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<112, 114, 101, 118, 105, 111, 117, 115, 84, 111, 116, 97, 108>>, converted, {})
previousTotal == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<102, 105, 114, 115, 116, 68, 97, 121, 65, 118, 101, 114, 97, 103, 101>>, converted.args)
firstDayAverage == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ previousAverage
        \/ previousTotal
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 489
Units20 == StringUnits("0")
Units53 == StringUnits("1")
Units54 == StringUnits("2")
Units120 == StringUnits("to")
Units278 == StringUnits("String")
Units304 == StringUnits("coords")
Units1210 == StringUnits("result")
Units1722 == StringUnits("Color")
Units4533 == StringUnits("acescg")
Units4548 == StringUnits("acescc")
Units4640 == StringUnits("tested")
Units4641 == StringUnits("expected")
Units4642 == StringUnits("shadowPixel")
Units4643 == StringUnits("transitionPixel")
Units4644 == StringUnits("linearRedReturns")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4640, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1210, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4641, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4640, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Binaryjclcod4f_6(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 65536, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units20), Binaryjclcod4f_6(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units53), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units54), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_8(s, ctx) ==
  LET a2 == Arrayjclcod4f_7(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units4533), Val(a2)>>)
Units4645 == <<4588, 55407, 9, 19>>
Newjclcod4f_9(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1722, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units4645, Val(r), Argumentsjclcod4f_8(r.s, ctx), Units1722)
Memberjclcod4f_10(s, ctx) ==
  LET r == Newjclcod4f_9(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units120), TRUE, Empty))
Units4646 == <<4588, 55407, 9, 58>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4646, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units4548)>>))
Memberjclcod4f_12(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units120), TRUE, Empty))
Units4647 == <<4588, 55407, 9, 71>>
Calljclcod4f_13(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_12(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4647, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units4533)>>))
MemberValuejclcod4f_14(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_13(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units304), pos)
Units4648 == <<4588, 55407, 9, 84>>
Memberjclcod4f_15(s, ctx) ==
  LET r == MemberValuejclcod4f_14(s, ctx, Units4648) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_16(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_15(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4649 == <<4588, 55407, 9, 12>>
Calljclcod4f_17(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units278, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4649, Val(c), Undefined, Argumentsjclcod4f_16(c.s, ctx), Units278)
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1210, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_17(t.s, ctx)))
Units4650 == StringUnits("0.0000152587890625")
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4641, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units4650)))
Statementsjclcod4f_20(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_18(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_19(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 156>>, naming |-> [naming |-> "static", sfi |-> Units4642, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_21(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_22(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4642, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_21(l1.s, ctx, Str(Units4642))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Binaryjclcod4f_24(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "/", Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 32768, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_25(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units20), Binaryjclcod4f_24(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units53), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units54), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_26(s, ctx) ==
  LET a2 == Arrayjclcod4f_25(s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Str(Units4533), Val(a2)>>)
Units4651 == <<4588, 55407, 15, 19>>
Newjclcod4f_27(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1722, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE NewNamedAt(Units4651, Val(r), Argumentsjclcod4f_26(r.s, ctx), Units1722)
Memberjclcod4f_28(s, ctx) ==
  LET r == Newjclcod4f_27(s, ctx) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units120), TRUE, Empty))
Units4652 == <<4588, 55407, 15, 58>>
Calljclcod4f_29(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_28(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4652, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units4548)>>))
Memberjclcod4f_30(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_29(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units120), TRUE, Empty))
Units4653 == <<4588, 55407, 15, 71>>
Calljclcod4f_31(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_30(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units4653, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units4533)>>))
MemberValuejclcod4f_32(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units304), pos)
Units4654 == <<4588, 55407, 15, 84>>
Memberjclcod4f_33(s, ctx) ==
  LET r == MemberValuejclcod4f_32(s, ctx, Units4654) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])))
Argumentsjclcod4f_34(s, ctx) ==
  LET a1 == GetValueThen(Memberjclcod4f_33(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units4655 == <<4588, 55407, 15, 12>>
Calljclcod4f_35(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units278, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units4655, Val(c), Undefined, Argumentsjclcod4f_34(c.s, ctx), Units278)
Assignjclcod4f_36(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1210, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_35(t.s, ctx)))
Units4656 == StringUnits("0.000030517578125")
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units4641, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units4656)))
Statementsjclcod4f_38(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_36(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_37(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 157, 311>>, naming |-> [naming |-> "static", sfi |-> Units4643, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_39(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_40(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4643, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_39(l1.s, ctx, Str(Units4643))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_41(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units4640, TRUE, <<>>))
Binaryjclcod4f_42(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1210, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units4641, TRUE, <<>>))
Logicaljclcod4f_43(s, ctx) ==
  LET r == Unaryjclcod4f_41(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_42(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 312, 347>>, naming |-> [naming |-> "static", sfi |-> Units4644, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_44(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_45(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units4644, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_44(l1.s, ctx, Str(Units4644))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_20(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_38(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_43(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 104, 97, 100, 111, 119, 80, 105, 120, 101, 108>>, converted, {})
shadowPixel == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<116, 114, 97, 110, 115, 105, 116, 105, 111, 110, 80, 105, 120, 101, 108>>, converted, {})
transitionPixel == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<108, 105, 110, 101, 97, 114, 82, 101, 100, 82, 101, 116, 117, 114, 110, 115>>, converted.args)
linearRedReturns == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ shadowPixel
        \/ transitionPixel
Spec == /\ Init
        /\ [][Next]_vars
====
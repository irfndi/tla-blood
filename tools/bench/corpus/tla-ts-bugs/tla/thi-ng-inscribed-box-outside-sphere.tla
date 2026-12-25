---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 1238
Units136 == StringUnits("0")
Units138 == StringUnits("1")
Units139 == StringUnits("2")
Units184 == StringUnits("inscribedAABB")
Units252 == StringUnits("String")
Units371 == StringUnits("size")
Units411 == StringUnits("sphere")
Arraynve86xys_1391(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units136), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units138), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units139), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Membernve86xys_2148(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1217, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1393), TRUE, Empty))
Units1395 == StringUnits("Math.sqrt")
Units1531 == StringUnits("expected")
Units2385 == StringUnits("result")
Units5560 == StringUnits("tested")
Units5561 == StringUnits("sphereInput")
Units5562 == StringUnits("centerAndRadius")
Units5563 == StringUnits("zeroRadius")
Units5564 == StringUnits("cornersTouchSphere")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5560, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units2385, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1531, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units5560, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units5565 == <<4588, 55407, 9, 56>>
Calljclcod4f_8(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_2148(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5565, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>), Units1395)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == Arraynve86xys_1391(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == GetValueThen(Calljclcod4f_8(a1.s, ctx)) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units5566 == <<4588, 55407, 9, 33>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units411, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5566, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units411)
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_10(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5567 == <<4588, 55407, 9, 19>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units184, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5567, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units184)
MemberValuejclcod4f_13(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units371), pos)
Units5568 == <<4588, 55407, 9, 66>>
Argumentsjclcod4f_14(s, ctx) ==
  LET a1 == MemberValuejclcod4f_13(s, ctx, Units5568) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5569 == <<4588, 55407, 9, 12>>
Calljclcod4f_15(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units252, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5569, Val(c), Undefined, Argumentsjclcod4f_14(c.s, ctx), Units252)
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2385, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_15(t.s, ctx)))
Units5570 == StringUnits("2,2,2")
Assignjclcod4f_17(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1531, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units5570)))
Statementsjclcod4f_18(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_16(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_17(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 120>>, naming |-> [naming |-> "static", sfi |-> Units5561, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_19(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_20(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5561, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_19(l1.s, ctx, Str(Units5561))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_22(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units136), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units138), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units139), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Units5571 == <<4588, 55407, 15, 53>>
Calljclcod4f_24(s, ctx) ==
  LET c == CalleeThen(Membernve86xys_2148(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5571, Val(c).f, Val(c).this, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0])>>), Units1395)
Binaryjclcod4f_25(s, ctx) ==
  LET r == Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])) IN IF IsAbrupt(r) THEN r ELSE BinaryRightThen(Val(r), "*", GetValueThen(Calljclcod4f_24(r.s, ctx)))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == Arrayjclcod4f_22(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Binaryjclcod4f_25(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units5572 == <<4588, 55407, 15, 19>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units184, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5572, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units184)
MemberValuejclcod4f_28(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_27(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units371), pos)
Units5573 == <<4588, 55407, 15, 62>>
Argumentsjclcod4f_29(s, ctx) ==
  LET a1 == MemberValuejclcod4f_28(s, ctx, Units5573) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5574 == <<4588, 55407, 15, 12>>
Calljclcod4f_30(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units252, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5574, Val(c), Undefined, Argumentsjclcod4f_29(c.s, ctx), Units252)
Assignjclcod4f_31(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2385, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_30(t.s, ctx)))
Units5575 == StringUnits("4,4,4")
Assignjclcod4f_32(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1531, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units5575)))
Statementsjclcod4f_33(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_31(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_32(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 121, 236>>, naming |-> [naming |-> "static", sfi |-> Units5562, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_34(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_35(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5562, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_34(l1.s, ctx, Str(Units5562))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Argumentsjclcod4f_38(s, ctx) ==
  LET a1 == Arrayjclcod4f_22(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0])>>)
Units5576 == <<4588, 55407, 21, 33>>
Calljclcod4f_39(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units411, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5576, Val(c), Undefined, Argumentsjclcod4f_38(c.s, ctx), Units411)
Argumentsjclcod4f_40(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_39(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5577 == <<4588, 55407, 21, 19>>
Calljclcod4f_41(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units184, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5577, Val(c), Undefined, Argumentsjclcod4f_40(c.s, ctx), Units184)
MemberValuejclcod4f_42(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_41(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units371), pos)
Units5578 == <<4588, 55407, 21, 55>>
Argumentsjclcod4f_43(s, ctx) ==
  LET a1 == MemberValuejclcod4f_42(s, ctx, Units5578) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units5579 == <<4588, 55407, 21, 12>>
Calljclcod4f_44(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units252, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units5579, Val(c), Undefined, Argumentsjclcod4f_43(c.s, ctx), Units252)
Assignjclcod4f_45(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units2385, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_44(t.s, ctx)))
Units5580 == StringUnits("0,0,0")
Assignjclcod4f_46(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1531, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units5580)))
Statementsjclcod4f_47(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_45(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_46(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 237, 345>>, naming |-> [naming |-> "static", sfi |-> Units5563, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_48(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_49(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5563, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_48(l1.s, ctx, Str(Units5563))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_50(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units5560, TRUE, <<>>))
Binaryjclcod4f_51(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units2385, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units1531, TRUE, <<>>))
Logicaljclcod4f_52(s, ctx) ==
  LET r == Unaryjclcod4f_50(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_51(r.s, ctx)
CodeRecordjclcod4f_4 == [id |-> CodeBasejclcod4f + 4, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 346, 381>>, naming |-> [naming |-> "static", sfi |-> Units5564, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_53(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_4, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_54(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units5564, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_53(l1.s, ctx, Str(Units5564))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_18(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_33(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_47(i.s, i.ctx)
Codejclcod4f_4(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_52(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 112, 104, 101, 114, 101, 73, 110, 112, 117, 116>>, converted, {}, a, "sphereInput throws: ", ", at model.ts:7")
sphereInput == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<99, 101, 110, 116, 101, 114, 65, 110, 100, 82, 97, 100, 105, 117, 115>>, converted, {}, a, "centerAndRadius throws: ", ", at model.ts:13")
centerAndRadius == heap' \in ApplyTo(Step2, <<heap>>)
Step3(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<122, 101, 114, 111, 82, 97, 100, 105, 117, 115>>, converted, {}, a, "zeroRadius throws: ", ", at model.ts:19")
zeroRadius == heap' \in ApplyTo(Step3, <<heap>>)
Check4(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<99, 111, 114, 110, 101, 114, 115, 84, 111, 117, 99, 104, 83, 112, 104, 101, 114, 101>>, converted.args)
cornersTouchSphere == ApplyTo(Check4, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ sphereInput
        \/ centerAndRadius
        \/ zeroRadius
Spec == /\ Init
        /\ [][Next]_vars
====
---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 213
Units118 == StringUnits("0")
Units120 == StringUnits("1")
Units121 == StringUnits("2")
Units322 == StringUnits("roundedRect")
Units405 == StringUnits("3")
Units487 == StringUnits("points")
Units497 == StringUnits("geo")
Units523 == StringUnits("expected")
Units665 == StringUnits("segments")
Arraynve86xys_1976(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Units1141 == StringUnits("tested")
Units1142 == StringUnits("result")
Units1143 == StringUnits("inset")
Units1144 == StringUnits("square")
Units1145 == StringUnits("edgeEndsAtCorner")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1141, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1142, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units523, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1141, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 24, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 16, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  Ok(e2.s, 2))
Unaryjclcod4f_8(s, ctx) ==
  UnaryThen("-", Ok(s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0])))
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Unaryjclcod4f_8(e1.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units121), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units405), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_10(s, ctx) ==
  LET a1 == Arraynve86xys_1976(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrayjclcod4f_7(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Arrayjclcod4f_9(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units1146 == <<4588, 55407, 9, 12>>
Calljclcod4f_11(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units322, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1146, Val(c), Undefined, Argumentsjclcod4f_10(c.s, ctx), Units322)
MemberValuejclcod4f_12(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units665), pos)
Units1147 == <<4588, 55407, 9, 50>>
Memberjclcod4f_13(s, ctx) ==
  LET r == MemberValuejclcod4f_12(s, ctx, Units1147) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_14(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units497), pos)
Units1148 == <<4588, 55407, 9, 62>>
MemberValuejclcod4f_15(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_14(s, ctx, Units1148) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units487), pos)
Units1149 == <<4588, 55407, 9, 66>>
Memberjclcod4f_16(s, ctx) ==
  LET r == MemberValuejclcod4f_15(s, ctx, Units1149) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Units1150 == StringUnits("join")
Memberjclcod4f_17(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_16(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1150), TRUE, Empty))
Units1151 == <<4588, 55407, 9, 76>>
Units1152 == StringUnits(",")
Calljclcod4f_18(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_17(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1151, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1152)>>))
Assignjclcod4f_19(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1142, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_18(t.s, ctx)))
Units1153 == StringUnits("24,0")
Assignjclcod4f_20(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units523, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units1153)))
Statementsjclcod4f_21(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_19(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_20(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 133>>, naming |-> [naming |-> "static", sfi |-> Units1143, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_22(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_23(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1143, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_22(l1.s, ctx, Str(Units1143))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_27(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units118), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units120), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units121), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units405), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Argumentsjclcod4f_28(s, ctx) ==
  LET a1 == Arraynve86xys_1976(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Arrayjclcod4f_7(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  LET a3 == Arrayjclcod4f_27(a2.s, ctx) IN IF IsAbrupt(a3) THEN a3 ELSE
  Ok(a3.s, <<Val(a1), Val(a2), Val(a3)>>)
Units1154 == <<4588, 55407, 15, 12>>
Calljclcod4f_29(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units322, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units1154, Val(c), Undefined, Argumentsjclcod4f_28(c.s, ctx), Units322)
MemberValuejclcod4f_30(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_29(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units665), pos)
Units1155 == <<4588, 55407, 15, 49>>
Memberjclcod4f_31(s, ctx) ==
  LET r == MemberValuejclcod4f_30(s, ctx, Units1155) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
MemberValuejclcod4f_32(s, ctx, pos) ==
  LET r == GetValueThen(Memberjclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units497), pos)
Units1156 == <<4588, 55407, 15, 61>>
MemberValuejclcod4f_33(s, ctx, pos) ==
  LET r == MemberValuejclcod4f_32(s, ctx, Units1156) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units487), pos)
Units1157 == <<4588, 55407, 15, 65>>
Memberjclcod4f_34(s, ctx) ==
  LET r == MemberValuejclcod4f_33(s, ctx, Units1157) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0])))
Memberjclcod4f_35(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units1150), TRUE, Empty))
Units1158 == <<4588, 55407, 15, 75>>
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units1158, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units1152)>>))
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units1142, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_36(t.s, ctx)))
Statementsjclcod4f_39(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_20(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 134, 265>>, naming |-> [naming |-> "static", sfi |-> Units1144, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1144, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_40(l1.s, ctx, Str(Units1144))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_42(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units1141, TRUE, <<>>))
Binaryjclcod4f_43(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units1142, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units523, TRUE, <<>>))
Logicaljclcod4f_44(s, ctx) ==
  LET r == Unaryjclcod4f_42(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_43(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 266, 301>>, naming |-> [naming |-> "static", sfi |-> Units1145, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units1145, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units1145))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_21(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_39(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_44(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<105, 110, 115, 101, 116>>, converted, {})
inset == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 113, 117, 97, 114, 101>>, converted, {})
square == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<101, 100, 103, 101, 69, 110, 100, 115, 65, 116, 67, 111, 114, 110, 101, 114>>, converted.args)
edgeEndsAtCorner == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ inset
        \/ square
Spec == /\ Init
        /\ [][Next]_vars
====
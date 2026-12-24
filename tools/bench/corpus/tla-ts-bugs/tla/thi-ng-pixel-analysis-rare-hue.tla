---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 149
Units56 == <<1>>
Units63 == StringUnits("0")
Units65 == StringUnits("1")
Units66 == StringUnits("2")
Units245 == StringUnits("colors")
Units360 == StringUnits("temperature")
Units364 == StringUnits("Array")
Units375 == StringUnits("String")
Units684 == StringUnits("meanHue")
Units696 == StringUnits("tested")
Units697 == StringUnits("result")
Units698 == StringUnits("expected")
Units699 == StringUnits("smallAccent")
Units700 == StringUnits("largerShare")
Units701 == StringUnits("meanFollowsAccent")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units696, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units697, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units698, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Arrayjclcod4f_5(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units63), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 0, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units65), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units66), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_6(s, ctx) ==
  LET a1 == Arrayjclcod4f_5(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units702 == <<4588, 55407, 8, 22>>
Calljclcod4f_7(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units364, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units702, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 25, m |-> <<>>, e |-> 0])>>), Units364)
Units703 == StringUnits("fill")
Memberjclcod4f_8(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_7(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units703), TRUE, Empty))
Units704 == <<4588, 55407, 8, 32>>
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units704, Val(c).f, Val(c).this, Argumentsjclcod4f_6(c.s, ctx))
Arrayjclcod4f_10(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units63), Ok(a.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units56, e |-> -1]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units65), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units66), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Arrayjclcod4f_10(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units705 == <<4588, 55407, 8, 52>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units364, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units705, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 25, m |-> <<>>, e |-> 0])>>), Units364)
Memberjclcod4f_13(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units703), TRUE, Empty))
Units706 == <<4588, 55407, 8, 62>>
Calljclcod4f_14(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units706, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx))
Arrayjclcod4f_15(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units63), Ok(a.s, Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> <<3>>, e |-> -2]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units65), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units66), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Arrayjclcod4f_16(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == GetValueThen(Calljclcod4f_9(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIterator(e1.s, Val(e1), "sync") IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  LET e2 == GetValueThen(Calljclcod4f_14(e1p.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e2i == GetIterator(e2.s, Val(e2), "sync") IN IF IsAbrupt(e2i) THEN e2i ELSE
  LET e2p == SpreadIntoArray(e2i.s, Val(a), Val(e2i), Val(e1p)) IN IF IsAbrupt(e2p) THEN e2p ELSE
  LET e3 == ArrayElementResult(Val(a), Str(NumToString(NumFromInt(Val(e2p)))), Arrayjclcod4f_15(e2p.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, Val(e2p) + 1))
Declarejclcod4f_17(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units245, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_16(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_18(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units696, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Argumentsjclcod4f_19(s, ctx) ==
  LET a1 == LocalValue(s, 1, Units245) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units707 == <<4588, 55407, 10, 19>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units360, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units707, Val(c), Undefined, Argumentsjclcod4f_19(c.s, ctx), Units360)
MemberValuejclcod4f_21(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_20(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units684), pos)
Units708 == <<4588, 55407, 10, 39>>
Argumentsjclcod4f_22(s, ctx) ==
  LET a1 == MemberValuejclcod4f_21(s, ctx, Units708) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units709 == <<4588, 55407, 10, 12>>
Calljclcod4f_23(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units375, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units709, Val(c), Undefined, Argumentsjclcod4f_22(c.s, ctx), Units375)
Assignjclcod4f_24(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units697, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_23(t.s, ctx)))
Units710 == StringUnits("0.75")
Assignjclcod4f_25(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units698, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units710)))
Statementsjclcod4f_26(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_17(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_18(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_24(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_25(q3.s, ctx), Val(q3))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_26(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 190>>, naming |-> [naming |-> "static", sfi |-> Units699, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_27(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_28(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units699, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_27(l1.s, ctx, Str(Units699))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units711 == <<4588, 55407, 15, 22>>
Calljclcod4f_31(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units364, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units711, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 24, m |-> <<>>, e |-> 0])>>), Units364)
Memberjclcod4f_32(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_31(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units703), TRUE, Empty))
Units712 == <<4588, 55407, 15, 32>>
Calljclcod4f_33(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_32(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units712, Val(c).f, Val(c).this, Argumentsjclcod4f_6(c.s, ctx))
Units713 == <<4588, 55407, 15, 52>>
Calljclcod4f_36(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units364, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units713, Val(c), Undefined, Ok(c.s, <<Num([k |-> "int", neg |-> FALSE, i |-> 24, m |-> <<>>, e |-> 0])>>), Units364)
Memberjclcod4f_37(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_36(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units703), TRUE, Empty))
Units714 == <<4588, 55407, 15, 62>>
Calljclcod4f_38(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_37(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units714, Val(c).f, Val(c).this, Argumentsjclcod4f_11(c.s, ctx))
Arrayjclcod4f_40(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == GetValueThen(Calljclcod4f_33(a.s, ctx)) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e1i == GetIterator(e1.s, Val(e1), "sync") IN IF IsAbrupt(e1i) THEN e1i ELSE
  LET e1p == SpreadIntoArray(e1i.s, Val(a), Val(e1i), 0) IN IF IsAbrupt(e1p) THEN e1p ELSE
  LET e2 == GetValueThen(Calljclcod4f_38(e1p.s, ctx)) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e2i == GetIterator(e2.s, Val(e2), "sync") IN IF IsAbrupt(e2i) THEN e2i ELSE
  LET e2p == SpreadIntoArray(e2i.s, Val(a), Val(e2i), Val(e1p)) IN IF IsAbrupt(e2p) THEN e2p ELSE
  LET e3 == ArrayElementResult(Val(a), Str(NumToString(NumFromInt(Val(e2p)))), Arrayjclcod4f_15(e2p.s, ctx)) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, Val(e2p) + 1))
Declarejclcod4f_41(s, ctx) ==
  LET l1 == Ok(s, LocalReference(1, TRUE, Units245, TRUE)) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrayjclcod4f_40(l1.s, ctx)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units715 == <<4588, 55407, 17, 19>>
Calljclcod4f_44(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units360, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units715, Val(c), Undefined, Argumentsjclcod4f_19(c.s, ctx), Units360)
MemberValuejclcod4f_45(s, ctx, pos) ==
  LET r == GetValueThen(Calljclcod4f_44(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units684), pos)
Units716 == <<4588, 55407, 17, 39>>
Argumentsjclcod4f_46(s, ctx) ==
  LET a1 == MemberValuejclcod4f_45(s, ctx, Units716) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units717 == <<4588, 55407, 17, 12>>
Calljclcod4f_47(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units375, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units717, Val(c), Undefined, Argumentsjclcod4f_46(c.s, ctx), Units375)
Assignjclcod4f_48(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units697, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_47(t.s, ctx)))
Statementsjclcod4f_50(s, ctx) ==
  LET q1 == StatementResult(Declarejclcod4f_41(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_18(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  LET q3 == StatementResult(Assignjclcod4f_48(q2.s, ctx), Val(q2)) IN IF IsAbrupt(q3) THEN q3 ELSE
  StatementResult(Assignjclcod4f_25(q3.s, ctx), Val(q3))
Bodyjclcod4f_2(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_50(s, bodyCtx)
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 191, 380>>, naming |-> [naming |-> "static", sfi |-> Units700, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_51(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_52(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units700, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_51(l1.s, ctx, Str(Units700))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_53(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units696, TRUE, <<>>))
Binaryjclcod4f_54(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units697, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units698, TRUE, <<>>))
Logicaljclcod4f_55(s, ctx) ==
  LET r == Unaryjclcod4f_53(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_54(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 381, 416>>, naming |-> [naming |-> "static", sfi |-> Units701, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_56(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_57(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units701, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_56(l1.s, ctx, Str(Units701))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_2(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_2([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_55(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<115, 109, 97, 108, 108, 65, 99, 99, 101, 110, 116>>, converted, {})
smallAccent == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<108, 97, 114, 103, 101, 114, 83, 104, 97, 114, 101>>, converted, {})
largerShare == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 101, 97, 110, 70, 111, 108, 108, 111, 119, 115, 65, 99, 99, 101, 110, 116>>, converted.args)
meanFollowsAccent == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ smallAccent
        \/ largerShare
Spec == /\ Init
        /\ [][Next]_vars
====
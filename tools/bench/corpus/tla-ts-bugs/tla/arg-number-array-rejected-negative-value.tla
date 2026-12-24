---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 7
Units2 == StringUnits("argv")
Units15 == StringUnits("result")
Units58 == StringUnits("0")
Units59 == StringUnits("1")
Units85 == StringUnits("arg")
Units109 == StringUnits("Number")
Units128 == StringUnits("code")
Units147 == StringUnits("tested")
Units148 == StringUnits("expected")
Units149 == StringUnits("checkNegative")
Units150 == StringUnits("inlineNegative")
Units151 == StringUnits("arrayAcceptsNegative")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units147, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units15, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units148, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units147, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units152 == StringUnits("3,-5")
Assignjclcod4f_6(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units148, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units152)))
Arrayjclcod4f_7(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units58), IdentifierValue(a.s, ctx.lex, Units109, TRUE, <<>>)) IN IF IsAbrupt(e1) THEN e1 ELSE
  Ok(e1.s, 1))
Units153 == StringUnits("--offset")
Objectjclcod4f_8(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units153), Arrayjclcod4f_7(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Units154 == StringUnits("3")
Units155 == StringUnits("2")
Arrayjclcod4f_9(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units58), Ok(a.s, Str(Units153))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units59), Ok(e1.s, Str(Units154))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units155), Ok(e2.s, Str(Units153))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(Units154), Ok(e3.s, Str(<<45, 53>>))) IN IF IsAbrupt(e4) THEN e4 ELSE
  Ok(e4.s, 4))
Objectjclcod4f_10(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), Arrayjclcod4f_9(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_11(s, ctx) ==
  LET a1 == Objectjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_10(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units156 == <<4588, 55407, 11, 14>>
Calljclcod4f_12(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units85, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units156, Val(c), Undefined, Argumentsjclcod4f_11(c.s, ctx), Units85)
Memberjclcod4f_13(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_12(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Str(Units153)))
Units157 == StringUnits("join")
Memberjclcod4f_14(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_13(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units157), TRUE, Empty))
Units158 == <<4588, 55407, 11, 103>>
Units159 == StringUnits(",")
Calljclcod4f_15(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_14(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units158, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units159)>>))
Assignjclcod4f_16(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units15, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_15(t.s, ctx)))
Statementsjclcod4f_17(s, ctx) ==
  StatementResult(Assignjclcod4f_16(s, ctx), Empty)
Units160 == StringUnits("error")
MemberValuejclcod4f_18(s, ctx, pos) ==
  LET r == LocalValue(s, 1, Units160) IN IF IsAbrupt(r) THEN r ELSE PropertyValue(r.s, Val(r), Str(Units128), pos)
Units161 == <<4588, 55407, 13, 27>>
Argumentsjclcod4f_19(s, ctx) ==
  LET a1 == MemberValuejclcod4f_18(s, ctx, Units161) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units162 == StringUnits("String")
Units163 == <<4588, 55407, 13, 14>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units162, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units163, Val(c), Undefined, Argumentsjclcod4f_19(c.s, ctx), Units162)
Assignjclcod4f_21(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units15, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_20(t.s, ctx)))
Statementsjclcod4f_22(s, ctx) ==
  StatementResult(Assignjclcod4f_21(s, ctx), Empty)
Tryjclcod4f_23(s, ctx) ==
  LET r == Statementsjclcod4f_17(s, ctx) IN
  LET c == IF r.c.type = "throw" THEN IF IsExiting(r.s) THEN r ELSE Statementsjclcod4f_22(LocalInitialize(r.s, 1, r.c.value).s, ctx) ELSE r IN
  UpdateEmptyThen(Undefined, c)
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_6(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Tryjclcod4f_23(q2.s, ctx), Val(q2))
Bodyjclcod4f_1(s, f, ctx, args) ==
  LET bodyCtx == [ctx EXCEPT !.var = ctx.lex] IN
  Statementsjclcod4f_24(s, bodyCtx)
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 225>>, naming |-> [naming |-> "static", sfi |-> Units149, inferred |-> Empty], bare |-> TRUE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units149, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units149))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units164 == StringUnits("--offset=-7")
Arrayjclcod4f_30(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(Units58), Ok(a.s, Str(Units153))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(Units59), Ok(e1.s, Str(Units154))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(Units155), Ok(e2.s, Str(Units164))) IN IF IsAbrupt(e3) THEN e3 ELSE
  Ok(e3.s, 3))
Objectjclcod4f_31(s, ctx) ==
  LET o == OrdinaryObjectCreate(s, Intrinsic(s, "ObjectPrototype")) IN
  LET p1 == CreateDataThen(Val(o), Str(Units2), Arrayjclcod4f_30(o.s, ctx)) IN IF IsAbrupt(p1) THEN p1 ELSE
  Ok(p1.s, Val(o))
Argumentsjclcod4f_32(s, ctx) ==
  LET a1 == Objectjclcod4f_8(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  LET a2 == Objectjclcod4f_31(a1.s, ctx) IN IF IsAbrupt(a2) THEN a2 ELSE
  Ok(a2.s, <<Val(a1), Val(a2)>>)
Units165 == <<4588, 55407, 19, 12>>
Calljclcod4f_33(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units85, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units165, Val(c), Undefined, Argumentsjclcod4f_32(c.s, ctx), Units85)
Memberjclcod4f_34(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_33(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE MemberKeyThen(Val(r), TRUE, Ok(r.s, Str(Units153)))
Memberjclcod4f_35(s, ctx) ==
  LET r == GetValueThen(Memberjclcod4f_34(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units157), TRUE, Empty))
Units166 == <<4588, 55407, 19, 98>>
Calljclcod4f_36(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_35(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units166, Val(c).f, Val(c).this, Ok(c.s, <<Str(Units159)>>))
Assignjclcod4f_37(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units15, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_36(t.s, ctx)))
Units167 == StringUnits("3,-7")
Assignjclcod4f_38(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units148, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units167)))
Statementsjclcod4f_39(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_37(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_38(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 226, 380>>, naming |-> [naming |-> "static", sfi |-> Units150, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_40(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_41(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units150, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_40(l1.s, ctx, Str(Units150))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_42(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units147, TRUE, <<>>))
Binaryjclcod4f_43(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units15, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units148, TRUE, <<>>))
Logicaljclcod4f_44(s, ctx) ==
  LET r == Unaryjclcod4f_42(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_43(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 381, 416>>, naming |-> [naming |-> "static", sfi |-> Units151, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_45(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_46(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units151, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_45(l1.s, ctx, Str(Units151))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET r == Bodyjclcod4f_1([s EXCEPT !.frame = <<Empty>>], f, ctx, args) IN [r EXCEPT !.s.frame = s.frame]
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
  IN FaultActionOf(s, <<99, 104, 101, 99, 107, 78, 101, 103, 97, 116, 105, 118, 101>>, converted, {}, a, "checkNegative throws: ", ", at model.ts:7")
checkNegative == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<105, 110, 108, 105, 110, 101, 78, 101, 103, 97, 116, 105, 118, 101>>, converted, {}, a, "inlineNegative throws: ", ", at model.ts:17")
inlineNegative == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<97, 114, 114, 97, 121, 65, 99, 99, 101, 112, 116, 115, 78, 101, 103, 97, 116, 105, 118, 101>>, converted.args)
arrayAcceptsNegative == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ checkNegative
        \/ inlineNegative
Spec == /\ Init
        /\ [][Next]_vars
====
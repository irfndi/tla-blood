---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 15
Units4 == StringUnits("binarySearchNumeric")
Units9 == StringUnits("binarySearch32")
Units40 == StringUnits("tested")
Units41 == StringUnits("result")
Units42 == StringUnits("expected")
Units43 == StringUnits("fixedSearch")
Units44 == StringUnits("numericSearch")
Units45 == StringUnits("fifthItemFound")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units40, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units41, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units42, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units40, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units46 == StringUnits("4")
Arrayjclcod4f_6(s, ctx) ==
  LET a == ArrayCreate(s, 0, Intrinsic(s, "ArrayPrototype")) IN
  ArrayLiteralThen(Val(a), LET e1 == ArrayElementResult(Val(a), Str(<<48>>), Ok(a.s, Num([k |-> "int", neg |-> FALSE, i |-> 1, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e1) THEN e1 ELSE
  LET e2 == ArrayElementResult(Val(a), Str(<<49>>), Ok(e1.s, Num([k |-> "int", neg |-> FALSE, i |-> 2, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e2) THEN e2 ELSE
  LET e3 == ArrayElementResult(Val(a), Str(<<50>>), Ok(e2.s, Num([k |-> "int", neg |-> FALSE, i |-> 3, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e3) THEN e3 ELSE
  LET e4 == ArrayElementResult(Val(a), Str(<<51>>), Ok(e3.s, Num([k |-> "int", neg |-> FALSE, i |-> 4, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e4) THEN e4 ELSE
  LET e5 == ArrayElementResult(Val(a), Str(Units46), Ok(e4.s, Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e5) THEN e5 ELSE
  LET e6 == ArrayElementResult(Val(a), Str(<<53>>), Ok(e5.s, Num([k |-> "int", neg |-> FALSE, i |-> 6, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e6) THEN e6 ELSE
  LET e7 == ArrayElementResult(Val(a), Str(<<54>>), Ok(e6.s, Num([k |-> "int", neg |-> FALSE, i |-> 7, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e7) THEN e7 ELSE
  LET e8 == ArrayElementResult(Val(a), Str(<<55>>), Ok(e7.s, Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e8) THEN e8 ELSE
  LET e9 == ArrayElementResult(Val(a), Str(<<56>>), Ok(e8.s, Num([k |-> "int", neg |-> FALSE, i |-> 9, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e9) THEN e9 ELSE
  LET e10 == ArrayElementResult(Val(a), Str(<<57>>), Ok(e9.s, Num([k |-> "int", neg |-> FALSE, i |-> 10, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e10) THEN e10 ELSE
  LET e11 == ArrayElementResult(Val(a), Str(<<49, 48>>), Ok(e10.s, Num([k |-> "int", neg |-> FALSE, i |-> 11, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e11) THEN e11 ELSE
  LET e12 == ArrayElementResult(Val(a), Str(<<49, 49>>), Ok(e11.s, Num([k |-> "int", neg |-> FALSE, i |-> 12, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e12) THEN e12 ELSE
  LET e13 == ArrayElementResult(Val(a), Str(<<49, 50>>), Ok(e12.s, Num([k |-> "int", neg |-> FALSE, i |-> 13, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e13) THEN e13 ELSE
  LET e14 == ArrayElementResult(Val(a), Str(<<49, 51>>), Ok(e13.s, Num([k |-> "int", neg |-> FALSE, i |-> 14, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e14) THEN e14 ELSE
  LET e15 == ArrayElementResult(Val(a), Str(<<49, 52>>), Ok(e14.s, Num([k |-> "int", neg |-> FALSE, i |-> 15, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e15) THEN e15 ELSE
  LET e16 == ArrayElementResult(Val(a), Str(<<49, 53>>), Ok(e15.s, Num([k |-> "int", neg |-> FALSE, i |-> 16, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e16) THEN e16 ELSE
  LET e17 == ArrayElementResult(Val(a), Str(<<49, 54>>), Ok(e16.s, Num([k |-> "int", neg |-> FALSE, i |-> 17, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e17) THEN e17 ELSE
  LET e18 == ArrayElementResult(Val(a), Str(<<49, 55>>), Ok(e17.s, Num([k |-> "int", neg |-> FALSE, i |-> 18, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e18) THEN e18 ELSE
  LET e19 == ArrayElementResult(Val(a), Str(<<49, 56>>), Ok(e18.s, Num([k |-> "int", neg |-> FALSE, i |-> 19, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e19) THEN e19 ELSE
  LET e20 == ArrayElementResult(Val(a), Str(<<49, 57>>), Ok(e19.s, Num([k |-> "int", neg |-> FALSE, i |-> 20, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e20) THEN e20 ELSE
  LET e21 == ArrayElementResult(Val(a), Str(<<50, 48>>), Ok(e20.s, Num([k |-> "int", neg |-> FALSE, i |-> 21, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e21) THEN e21 ELSE
  LET e22 == ArrayElementResult(Val(a), Str(<<50, 49>>), Ok(e21.s, Num([k |-> "int", neg |-> FALSE, i |-> 22, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e22) THEN e22 ELSE
  LET e23 == ArrayElementResult(Val(a), Str(<<50, 50>>), Ok(e22.s, Num([k |-> "int", neg |-> FALSE, i |-> 23, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e23) THEN e23 ELSE
  LET e24 == ArrayElementResult(Val(a), Str(<<50, 51>>), Ok(e23.s, Num([k |-> "int", neg |-> FALSE, i |-> 24, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e24) THEN e24 ELSE
  LET e25 == ArrayElementResult(Val(a), Str(<<50, 52>>), Ok(e24.s, Num([k |-> "int", neg |-> FALSE, i |-> 25, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e25) THEN e25 ELSE
  LET e26 == ArrayElementResult(Val(a), Str(<<50, 53>>), Ok(e25.s, Num([k |-> "int", neg |-> FALSE, i |-> 26, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e26) THEN e26 ELSE
  LET e27 == ArrayElementResult(Val(a), Str(<<50, 54>>), Ok(e26.s, Num([k |-> "int", neg |-> FALSE, i |-> 27, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e27) THEN e27 ELSE
  LET e28 == ArrayElementResult(Val(a), Str(<<50, 55>>), Ok(e27.s, Num([k |-> "int", neg |-> FALSE, i |-> 28, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e28) THEN e28 ELSE
  LET e29 == ArrayElementResult(Val(a), Str(<<50, 56>>), Ok(e28.s, Num([k |-> "int", neg |-> FALSE, i |-> 29, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e29) THEN e29 ELSE
  LET e30 == ArrayElementResult(Val(a), Str(<<50, 57>>), Ok(e29.s, Num([k |-> "int", neg |-> FALSE, i |-> 30, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e30) THEN e30 ELSE
  LET e31 == ArrayElementResult(Val(a), Str(<<51, 48>>), Ok(e30.s, Num([k |-> "int", neg |-> FALSE, i |-> 31, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e31) THEN e31 ELSE
  LET e32 == ArrayElementResult(Val(a), Str(<<51, 49>>), Ok(e31.s, Num([k |-> "int", neg |-> FALSE, i |-> 32, m |-> <<>>, e |-> 0]))) IN IF IsAbrupt(e32) THEN e32 ELSE
  Ok(e32.s, 32))
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == Arrayjclcod4f_6(s, ctx) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "int", neg |-> FALSE, i |-> 5, m |-> <<>>, e |-> 0])>>)
Units47 == <<4588, 55407, 9, 19>>
Calljclcod4f_8(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units9, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units47, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units9)
Argumentsjclcod4f_9(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_8(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units48 == StringUnits("String")
Units49 == <<4588, 55407, 9, 12>>
Calljclcod4f_10(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units48, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units49, Val(c), Undefined, Argumentsjclcod4f_9(c.s, ctx), Units48)
Assignjclcod4f_11(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units41, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_10(t.s, ctx)))
Assignjclcod4f_12(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units42, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units46)))
Statementsjclcod4f_13(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_11(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_12(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 203>>, naming |-> [naming |-> "static", sfi |-> Units43, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_14(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_15(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units43, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_14(l1.s, ctx, Str(Units43))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units50 == <<4588, 55407, 15, 19>>
Calljclcod4f_19(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units4, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units50, Val(c), Undefined, Argumentsjclcod4f_7(c.s, ctx), Units4)
Argumentsjclcod4f_20(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_19(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units51 == <<4588, 55407, 15, 12>>
Calljclcod4f_21(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units48, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units51, Val(c), Undefined, Argumentsjclcod4f_20(c.s, ctx), Units48)
Assignjclcod4f_22(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units41, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_21(t.s, ctx)))
Statementsjclcod4f_24(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_22(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_12(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 204, 411>>, naming |-> [naming |-> "static", sfi |-> Units44, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_25(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_26(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units44, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_25(l1.s, ctx, Str(Units44))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_27(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units40, TRUE, <<>>))
Binaryjclcod4f_28(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units41, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units42, TRUE, <<>>))
Logicaljclcod4f_29(s, ctx) ==
  LET r == Unaryjclcod4f_27(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_28(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 412, 447>>, naming |-> [naming |-> "static", sfi |-> Units45, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_30(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_31(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units45, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_30(l1.s, ctx, Str(Units45))) IN IF IsAbrupt(d1) THEN d1 ELSE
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
  IN FaultActionOf(s, <<102, 105, 120, 101, 100, 83, 101, 97, 114, 99, 104>>, converted, {})
fixedSearch == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<110, 117, 109, 101, 114, 105, 99, 83, 101, 97, 114, 99, 104>>, converted, {})
numericSearch == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<102, 105, 102, 116, 104, 73, 116, 101, 109, 70, 111, 117, 110, 100>>, converted.args)
fifthItemFound == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ fixedSearch
        \/ numericSearch
Spec == /\ Init
        /\ [][Next]_vars
====
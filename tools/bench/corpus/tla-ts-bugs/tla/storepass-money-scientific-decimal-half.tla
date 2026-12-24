---- MODULE ProgramCode ----
EXTENDS ESRuntime, ESCanonical
CodeBasejclcod4f == 55
Units39 == StringUnits("defineCurrency")
Units109 == StringUnits("result")
Units178 == StringUnits("Money")
Units243 == StringUnits("fromNumber")
Units248 == StringUnits("toMinor")
Units448 == StringUnits("tested")
Units449 == StringUnits("expected")
Units450 == StringUnits("halfUnit")
Units451 == StringUnits("wholeUnits")
Units452 == StringUnits("minorUnitsMatch")
Declarejclcod4f_2(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units448, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, False)) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_3(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units109, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Declarejclcod4f_4(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units449, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Ok(l1.s, Str(<<>>))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Assignjclcod4f_5(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units448, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, True))
Units453 == <<4588, 55407, 9, 36>>
Units454 == StringUnits("CREDIT")
Calljclcod4f_6(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units39, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units453, Val(c), Undefined, Ok(c.s, <<Str(Units454), Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0])>>), Units39)
Units455 == <<5609, 9903, 27641, 26>>
Argumentsjclcod4f_7(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_6(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units455, e |-> -75])>>)
Memberjclcod4f_8(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units178, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units243), TRUE, Empty))
Units456 == <<4588, 55407, 9, 25>>
Units457 == StringUnits("Money.fromNumber")
Calljclcod4f_9(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units456, Val(c).f, Val(c).this, Argumentsjclcod4f_7(c.s, ctx), Units457)
Memberjclcod4f_10(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_9(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units248), TRUE, Empty))
Units458 == <<4588, 55407, 9, 78>>
Calljclcod4f_11(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_10(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units458, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_12(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_11(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units459 == StringUnits("String")
Units460 == <<4588, 55407, 9, 12>>
Calljclcod4f_13(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units459, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units460, Val(c), Undefined, Argumentsjclcod4f_12(c.s, ctx), Units459)
Assignjclcod4f_14(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units109, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_13(t.s, ctx)))
Units461 == StringUnits("3")
Assignjclcod4f_15(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units449, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units461)))
Statementsjclcod4f_16(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_14(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_15(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_1 == [id |-> CodeBasejclcod4f + 1, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 1, 133>>, naming |-> [naming |-> "static", sfi |-> Units450, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_17(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_1, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_18(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units450, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_17(l1.s, ctx, Str(Units450))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Units462 == <<4588, 55407, 15, 36>>
Calljclcod4f_20(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units39, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units462, Val(c), Undefined, Ok(c.s, <<Str(Units454), Num([k |-> "int", neg |-> FALSE, i |-> 8, m |-> <<>>, e |-> 0])>>), Units39)
Units463 == <<17949, 25136, 29469, 85>>
Argumentsjclcod4f_21(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_20(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1), Num([k |-> "fin", neg |-> FALSE, i |-> 0, m |-> Units463, e |-> -77])>>)
Units464 == <<4588, 55407, 15, 25>>
Calljclcod4f_23(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_8(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units464, Val(c).f, Val(c).this, Argumentsjclcod4f_21(c.s, ctx), Units457)
Memberjclcod4f_24(s, ctx) ==
  LET r == GetValueThen(Calljclcod4f_23(s, ctx)) IN IF IsAbrupt(r) THEN r ELSE Ok(r.s, Reference(Val(r), Str(Units248), TRUE, Empty))
Units465 == <<4588, 55407, 15, 77>>
Calljclcod4f_25(s, ctx) ==
  LET c == CalleeThen(Memberjclcod4f_24(s, ctx)) IN IF IsAbrupt(c) THEN c ELSE CallArgumentsAt(Units465, Val(c).f, Val(c).this, Ok(c.s, <<>>))
Argumentsjclcod4f_26(s, ctx) ==
  LET a1 == GetValueThen(Calljclcod4f_25(s, ctx)) IN IF IsAbrupt(a1) THEN a1 ELSE
  Ok(a1.s, <<Val(a1)>>)
Units466 == <<4588, 55407, 15, 12>>
Calljclcod4f_27(s, ctx) ==
  LET c == IdentifierValue(s, ctx.lex, Units459, TRUE, <<>>) IN IF IsAbrupt(c) THEN c ELSE CallNamedAt(Units466, Val(c), Undefined, Argumentsjclcod4f_26(c.s, ctx), Units459)
Assignjclcod4f_28(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units109, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), GetValueThen(Calljclcod4f_27(t.s, ctx)))
Units467 == StringUnits("2")
Assignjclcod4f_29(s, ctx) ==
  LET t == ResolveBinding(s, ctx, Units449, TRUE) IN IF IsAbrupt(t) THEN t ELSE IF Val(t).type # "reference" THEN ThrowError(t.s, "ReferenceError") ELSE PutValueThen(Val(t), Ok(t.s, Str(Units467)))
Statementsjclcod4f_30(s, ctx) ==
  LET q1 == StatementResult(Assignjclcod4f_5(s, ctx), Empty) IN IF IsAbrupt(q1) THEN q1 ELSE
  LET q2 == StatementResult(Assignjclcod4f_28(q1.s, ctx), Val(q1)) IN IF IsAbrupt(q2) THEN q2 ELSE
  StatementResult(Assignjclcod4f_29(q2.s, ctx), Val(q2))
CodeRecordjclcod4f_2 == [id |-> CodeBasejclcod4f + 2, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 134, 265>>, naming |-> [naming |-> "static", sfi |-> Units451, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_31(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_2, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_32(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units451, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_31(l1.s, ctx, Str(Units451))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Unaryjclcod4f_33(s, ctx) ==
  UnaryThen("!", IdentifierValue(s, ctx.lex, Units448, TRUE, <<>>))
Binaryjclcod4f_34(s, ctx) ==
  LET r == IdentifierValue(s, ctx.lex, Units109, TRUE, <<>>) IN IF IsAbrupt(r) THEN r ELSE EqualityRightThen(Val(r), "===", IdentifierValue(r.s, ctx.lex, Units449, TRUE, <<>>))
Logicaljclcod4f_35(s, ctx) ==
  LET r == Unaryjclcod4f_33(s, ctx) IN IF IsAbrupt(r) THEN r ELSE IF ToBooleanValue(Val(r)) THEN r ELSE Binaryjclcod4f_34(r.s, ctx)
CodeRecordjclcod4f_3 == [id |-> CodeBasejclcod4f + 3, strict |-> TRUE, kind |-> "normal", length |-> 0, sourceText |-> <<300734575, 266, 301>>, naming |-> [naming |-> "static", sfi |-> Units452, inferred |-> Empty], bare |-> FALSE]
Arrowjclcod4f_36(s, ctx, name) ==
  LET f == CodeFunctionCreate(s, Intrinsic(s, "FunctionPrototype"), CodeRecordjclcod4f_3, TRUE, ctx.lex, ctx.priv) IN Ok(SetFunctionName(f.s, f.v, name, <<>>), f.v)
Declarejclcod4f_37(s, ctx) ==
  LET l1 == ResolveBinding(s, ctx, Units452, TRUE) IN IF IsAbrupt(l1) THEN l1 ELSE
  LET d1 == InitializeReferencedThen(Val(l1), Arrowjclcod4f_36(l1.s, ctx, Str(Units452))) IN IF IsAbrupt(d1) THEN d1 ELSE
  Ok(d1.s, Empty)
Codejclcod4f_1(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_16(i.s, i.ctx)
Codejclcod4f_2(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  Statementsjclcod4f_30(i.s, i.ctx)
Codejclcod4f_3(s, f, ctx, args) ==
  LET i == PlainInstantiation(s, ctx, <<>>, args, TRUE) IN
  LET e == Logicaljclcod4f_35(i.s, i.ctx) IN IF IsAbrupt(e) THEN e ELSE Abrupt(e.s, Completion("return", Val(e), Empty))
VARIABLE heap
vars == <<heap>>
Step1(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<104, 97, 108, 102, 85, 110, 105, 116>>, converted, {}, a, "halfUnit throws: ", ", at model.ts:7")
halfUnit == heap' \in ApplyTo(Step1, <<heap>>)
Step2(a) ==
  LET s == StepStart(a[1])
      converted == [s |-> s, args |-> <<>>]
  IN FaultActionOf(s, <<119, 104, 111, 108, 101, 85, 110, 105, 116, 115>>, converted, {}, a, "wholeUnits throws: ", ", at model.ts:13")
wholeUnits == heap' \in ApplyTo(Step2, <<heap>>)
Check3(a) ==
  LET converted == [s |-> StepStart(a[1]), args |-> <<>>]
  IN HoldsOf(converted.s, <<109, 105, 110, 111, 114, 85, 110, 105, 116, 115, 77, 97, 116, 99, 104>>, converted.args)
minorUnitsMatch == ApplyTo(Check3, <<heap>>)
InitialSet == ApplyTo(InitialStates, InitialState)
Init == heap \in InitialSet
Next == \/ halfUnit
        \/ wholeUnits
Spec == /\ Init
        /\ [][Next]_vars
====